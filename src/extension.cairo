// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (C) 2026 Adrián Vargas Rodríguez (@0xAdrianvrj)

pub const TICK_SPACING: u128 = 200;

// constructor
        ICoreDispatcher { contract_address: ekubo_core }
            .set_call_points(
                CallPoints {
                    before_initialize_pool: true,
                    after_initialize_pool: false,
                    before_swap: false,
                    after_swap: false,
                    before_update_position: false,
                    after_update_position: false,
                    before_collect_fees: false,
                    after_collect_fees: false,
                },
            );

    #[abi(embed_v0)]
    impl ExtensionImpl of IExtension<ContractState> {
        /// Core calls this when anyone but this contract opens a pool that names it as
        /// the extension, and never for `graduate`. Refusing means a graduation pool
        /// cannot exist, let alone hold someone's liquidity, before its market graduates.
        fn before_initialize_pool(
            ref self: ContractState, caller: ContractAddress, pool_key: PoolKey, initial_tick: i129,
        ) {
            panic!("only graduation opens pools")
        }
    }

        /// Pool and position for a market. Ekubo orders the pair by address, so the
        /// range "start price and up" flips when the token sorts after the quote.
        fn pool(
            self: @ContractState, token: ContractAddress, market: @Market,
        ) -> (PoolKey, Bounds, bool) {
            let quote = *market.quote;
            let token_felt: felt252 = token.into();
            let quote_felt: felt252 = quote.into();
            let token_is_0 = Into::<felt252, u256>::into(token_felt) < quote_felt.into();
            let fee: u128 = mul_div((*market.fee_bps).into(), TWO_POW_128, BPS).try_into().unwrap();
            let max = i129 { mag: MAX_TICK / TICK_SPACING * TICK_SPACING, sign: false };
            let start = *market.start_tick;
            if token_is_0 {
                (
                    PoolKey {
                        token0: token,
                        token1: quote,
                        fee,
                        tick_spacing: TICK_SPACING,
                        extension: get_contract_address(),
                    },
                    Bounds { lower: start, upper: max },
                    true,
                )
            } else {
                (
                    PoolKey {
                        token0: quote,
                        token1: token,
                        fee,
                        tick_spacing: TICK_SPACING,
                        extension: get_contract_address(),
                    },
                    Bounds { lower: tick_neg(max), upper: tick_neg(start) },
                    false,
                )
            }
        }
