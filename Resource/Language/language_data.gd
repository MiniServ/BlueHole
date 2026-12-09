extends Resource

class_name LangData
# 0: 한국어, 1: 영어, 2: 중국어 간체, 3: 중국어 번체, 4: 일본어

static var language = 0

#플레이어 스태이터스
static var stat = {
	0: {
		"data": "캐릭터 데이터",
		"hp": "최대체력",
		"eng": "에너지",
		"def": "방어력",
		"stamina": "지구력",
		"speed": "이동속도",
		"weight": "중량",
		"atk": "공격력",
		"absorb": "흡수",
		"adapt": "적응",
		"luck": "행운",
		"watk": "무기공격력",
		"reduce": "데미지경감",
		"resist": "상태이상저항",
		"level": "레벨",
		"stone": "소지 성혼석",
		"reduce rate": "데미지 경감률",
		"slow": "둔화 저항",
		"poison": "독 저항",
		"burn": "화상 저항",
		"frost": "동상 저항",
		"dark": "암흑 저항",
		"confuse": "혼란 저항",
		"death": "죽음 저항",
		"reroll": "새로고침",
	},
	1: {
		"data": "Character Data",
		"hp": "Max HP",
		"eng": "Max MP",
		"def": "Defense",
		"stamina": "Stamina",
		"speed": "Move SPD",
		"weight": "Weight",
		"patk": "P.ATK",
		"matk": "M.ATK",
		"absorb": "Absorb",
		"mastery": "Mastery",
		"luck": "Luck",
		"watk": "WPN ATK",
		"reduce": "DMG Reduce",
		"resist": "Resist",
		"level": "Level",
		"soul": "Souls",
		"reduce rate": "DMG Reduction",
		"slow": "Slow RES",
		"poison": "Poison RES",
		"burn": "Burn RES",
		"frost": "Frost RES",
		"dark": "Dark RES",
		"confuse": "Confuse RES",
		"death": "Death RES",
		"reroll": "Reroll",
	},
	2: {
		"data": "角色数据",
		"hp": "最大生命值",
		"eng": "最大魔力",
		"def": "防御力",
		"stamina": "耐力",
		"speed": "移动速度",
		"weight": "负重",
		"patk": "物理攻击力",
		"matk": "魔法攻击力",
		"absorb": "吸收",
		"mastery": "熟练度",
		"luck": "幸运",
		"watk": "武器攻击力",
		"reduce": "伤害减免",
		"resist": "异常状态抗性",
		"level": "等级",
		"soul": "持有灵魂",
		"reduce rate": "伤害减免率",
		"slow": "减速抗性",
		"poison": "毒抗性",
		"burn": "灼烧抗性",
		"frost": "冻伤抗性",
		"dark": "黑暗抗性",
		"confuse": "混乱抗性",
		"death": "死亡抗性",
		"reroll": "重随机",
	},
	3: {
		"data": "角色資料",
		"hp": "最大生命值",
		"eng": "最大魔力",
		"def": "防禦力",
		"stamina": "耐力",
		"speed": "移動速度",
		"weight": "負重",
		"patk": "物理攻擊力",
		"matk": "魔法攻擊力",
		"absorb": "吸收",
		"mastery": "熟練度",
		"luck": "幸運",
		"watk": "武器攻擊力",
		"reduce": "傷害減免",
		"resist": "異常狀態抗性",
		"level": "等級",
		"soul": "持有靈魂",
		"reduce rate": "傷害減免率",
		"slow": "減速抗性",
		"poison": "毒抗性",
		"burn": "灼燒抗性",
		"frost": "凍傷抗性",
		"dark": "黑暗抗性",
		"confuse": "混亂抗性",
		"death": "死亡抗性",
		"reroll": "重新隨機",
	},
	4: {
		"data": "キャラクターデータ",
		"hp": "最大HP",
		"eng": "最大MP",
		"def": "防御力",
		"stamina": "スタミナ",
		"speed": "移動速度",
		"weight": "重量",
		"patk": "物理攻撃力",
		"matk": "魔法攻撃力",
		"absorb": "吸収",
		"mastery": "熟練度",
		"luck": "運",
		"watk": "武器攻撃力",
		"reduce": "ダメージ軽減",
		"resist": "状態異常耐性",
		"level": "レベル",
		"soul": "所持ソウル",
		"reduce rate": "ダメージ軽減率",
		"slow": "鈍足耐性",
		"poison": "毒耐性",
		"burn": "炎上耐性",
		"frost": "凍傷耐性",
		"dark": "暗闇耐性",
		"confuse": "混乱耐性",
		"death": "死耐性",
		"reroll": "再抽選",
	}
}

#중량 정도
static var load_level = {
	0: {
		"very light": "매우 가벼움",
		"light": "가벼움",
		"medium": "보통",
		"heavy": "무거움",
		"very heavy": "매우 무거움",
		"overloaded": "과적",
	}
}

#포션 강화
static var potion_up = {
	0: {
		"coin_need": "필요코인",
		"current_up": "현재 강화",
		"after_up": "다음 강화",
		"amount": "총 개수",
		"hp": "HP 회복량",
		"eng": "MP 회복량",
	},
	1: {
		"coin_need": "Cost",
		"current_up": "Current Lv",
		"after_up": "Next Lv",
		"amount": "Amount",
		"hp": "HP Heal",
		"eng": "MP Heal",
	},
	2: {
		"coin_need": "所需金币",
		"current_up": "当前强化",
		"after_up": "下一级",
		"amount": "总数量",
		"hp": "HP恢复量",
		"eng": "MP恢复量",
	},
	3: {
		"coin_need": "所需金幣",
		"current_up": "目前強化",
		"after_up": "下一級",
		"amount": "總數量",
		"hp": "HP恢復量",
		"eng": "MP恢復量",
	},
	4: {
		"coin_need": "必要コイン",
		"current_up": "現在強化",
		"after_up": "次の強化",
		"amount": "所持数",
		"hp": "HP回復量",
		"eng": "MP回復量",
	}
}

#무기 강화
static var weapon_up = {
	0: {
		"select": "최대 강화 입니다",
		"unselect": "무기를 선택해 주세요",
		"watk": "무기공격력",
		"amount": "초기 개수",
	},
	1: {
		"select": "Max Level",
		"unselect": "Select a weapon",
		"watk": "WPN ATK",
		"amount": "Start Amount",
	},
	2: {
		"select": "已达最高强化",
		"unselect": "请选择武器",
		"watk": "武器攻击力",
		"amount": "初始数量",
	},
	3: {
		"select": "已達最高強化",
		"unselect": "請選擇武器",
		"watk": "武器攻擊力",
		"amount": "初始數量",
	},
	4: {
		"select": "最大強化です",
		"unselect": "武器を選択してください",
		"watk": "武器攻撃力",
		"amount": "初期個数",
	},
}

#동기화
static var syncro_name = {
	0: {
		"shark": "상어",
	},
}

#악세
static var accessory_name = {
	0: {
		"hp_acc": "체력증가",
		"hp_more_acc": "체력많이증가",
	},
}

#무기
static var weapon_name = {
	0: {
		"anchovy": "멸치",
		"sonic_generator": "초음파발생기",
		"gas_gun": "가스총",
		"cutlassfish": "갈치",
		"harpoon": "작살",
		"sardine": "정어리",
		"long_sword": "롱소드",
		"weapon_poleaxe": "검(궤도)",
		"weapon_inquisitor_axe": "검(난사)",
		"weapon_kingdom_knight_axe": "검(방향)",
		"weapon_wood_shield": "검(사출)",
		"weapon_guard_shield": "검(투척)",
		"weapon_iron_shield": "단검(자율)",
		"weapon_kingdom_knight_shield": "창(낙하)",
		"weapon_inquisitor_shield": "창(유도)",
	},
	1: {
		"long_sword": "Longsword",
		"weapon_poleaxe": "Sword(Orbit)",
		"weapon_inquisitor_axe": "Sword(Random)",
		"weapon_kingdom_knight_axe": "Sword(Directional)",
		"weapon_wood_shield": "Sword(Targeted)",
		"weapon_guard_shield": "Sword(Throw)",
		"weapon_iron_shield": "Dagger(Auto)",
		"weapon_kingdom_knight_shield": "Spear(Drop)",
		"weapon_inquisitor_shield": "Spear(Homing)",
	},
	2: {
		"long_sword": "长剑",
		"weapon_poleaxe": "剑（环绕）",
		"weapon_inquisitor_axe": "剑（随机）",
		"weapon_kingdom_knight_axe": "剑（定向）",
		"weapon_wood_shield": "剑（锁定）",
		"weapon_guard_shield": "剑（投掷）",
		"weapon_iron_shield": "匕首（自动）",
		"weapon_kingdom_knight_shield": "长枪（坠落）",
		"weapon_inquisitor_shield": "长枪（追踪）",
	},
	3: {
		"long_sword": "長劍",
		"weapon_poleaxe": "劍（環繞）",
		"weapon_inquisitor_axe": "劍（隨機）",
		"weapon_kingdom_knight_axe": "劍（定向）",
		"weapon_wood_shield": "劍（鎖定）",
		"weapon_guard_shield": "劍（投擲）",
		"weapon_iron_shield": "匕首（自動）",
		"weapon_kingdom_knight_shield": "長槍（墜落）",
		"weapon_inquisitor_shield": "長槍（追蹤）",
	},
	4: {
		"long_sword": "ロングソード",
		"weapon_poleaxe": "剣（旋回）",
		"weapon_inquisitor_axe": "剣（ランダム）",
		"weapon_kingdom_knight_axe": "剣（方向）",
		"weapon_wood_shield": "剣（ターゲット）",
		"weapon_guard_shield": "剣（投擲）",
		"weapon_iron_shield": "短剣（自律）",
		"weapon_kingdom_knight_shield": "槍（落下）",
		"weapon_inquisitor_shield": "槍（誘導）",
	},
}

#무기 종류
static var weapon_type = {
	0: {
		"sword": "검",
		"dagger": "단검",
		"spear": "창",
	},
	1: {
		"sword": "Sword",
		"dagger": "Dagger",
		"spear": "Spear",
	},
	2: {
		"sword": "剑",
		"dagger": "匕首",
		"spear": "长枪",
	},
	3: {
		"sword": "劍",
		"dagger": "匕首",
		"spear": "長槍",
	},
	4: {
		"sword": "剣",
		"dagger": "短剣",
		"spear": "槍",
	},
}

#무기 공격 종류
static var weapon_atk_type = {
	0: {
		"Orbit": "궤도",
		"Random": "난사",
		"Directional": "방향",
		"Targeted": "사출",
		"Throw": "투척",
		"Auto": "자율",
		"Drop": "낙하",
		"Homing": "유도",
	},
	1: {
		"Orbit": "Orbit",
		"Random": "Random",
		"Directional": "Directional",
		"Targeted": "Targeted",
		"Throw": "Throw",
		"Auto": "Auto",
		"Drop": "Drop",
		"Homing": "Homing",
	},
	2: {
		"Orbit": "环绕",
		"Random": "随机",
		"Directional": "定向",
		"Targeted": "锁定",
		"Throw": "投掷",
		"Auto": "自动",
		"Drop": "坠落",
		"Homing": "追踪",
	},
	3: {
		"Orbit": "環繞",
		"Random": "隨機",
		"Directional": "定向",
		"Targeted": "鎖定",
		"Throw": "投擲",
		"Auto": "自動",
		"Drop": "墜落",
		"Homing": "追蹤",
	},
	4: {
		"Orbit": "旋回",
		"Random": "ランダム",
		"Directional": "方向",
		"Targeted": "ターゲット",
		"Throw": "投擲",
		"Auto": "自律",
		"Drop": "落下",
		"Homing": "誘導",
	},
}

#무기 기술
static var weapon_skill = {
	0: {
		"acceleration": "가속",
	},
	1: {
		"acceleration": "Acceleration",
	},
	2: {
		"acceleration": "加速",
	},
	3: {
		"acceleration": "加速",
	},
	4: {
		"acceleration": "加速",
	},
}

#무기 상세
static var weapon_detail = {
	0: {
		"eng cost": "소비 에너지",
		"weight": "중량",
		"atk": "공격력",
		"scale": "보정",
		"cri": "치명타",
		"special": "특수",
		
		"physical": "물리",
		"magic": "마법",
		"physical scaling": "물리보정",
		"magic scaling": "마법보정",
		"critical": "치명타",
	},
	1: {
		"eng cost": "MP Cost",
		"weight": "Weight",
		"atk": "ATK",
		"physical": "Physical",
		"magic": "Magic",
		"physical scaling": "P. Scaling",
		"magic scaling": "M. Scaling",
		"critical": "Critical",
		"special": "Special",
	},
	2: {
		"eng cost": "MP消耗",
		"weight": "负重",
		"atk": "攻击力",
		"physical": "物理",
		"magic": "魔法",
		"physical scaling": "物理加成",
		"magic scaling": "魔法加成",
		"critical": "暴击",
		"special": "特殊",
	},
	3: {
		"eng cost": "MP消耗",
		"weight": "負重",
		"atk": "攻擊力",
		"physical": "物理",
		"magic": "魔法",
		"physical scaling": "物理加成",
		"magic scaling": "魔法加成",
		"critical": "暴擊",
		"special": "特殊",
	},
	4: {
		"eng cost": "消費MP",
		"weight": "重量",
		"atk": "攻撃力",
		"physical": "物理",
		"magic": "魔法",
		"physical scaling": "物理補正",
		"magic scaling": "魔法補正",
		"critical": "クリティカル",
		"special": "特殊",
	},
}

#포션 장비
static var potion_equip = {
	0: {
		"HP": "체력 회복물약",
		"ENG": "에너지 회복물약",
		"amount": "개수",
		"heal": "회복량",
	},
	1: {
		"HP": "HP Potion",
		"MP": "MP Potion",
		"amount": "Amount",
		"heal": "Recovery",
	},
	2: {
		"HP": "HP恢复药水",
		"MP": "MP恢复药水",
		"amount": "数量",
		"heal": "恢复量",
	},
	3: {
		"HP": "HP恢復藥水",
		"MP": "MP恢復藥水",
		"amount": "數量",
		"heal": "恢復量",
	},
	4: {
		"HP": "HP回復薬",
		"MP": "MP回復薬",
		"amount": "個数",
		"heal": "回復量",
	},
}
