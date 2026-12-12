import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第十三条（节选）　漳州古城所在地县级人民政府应当定期开展保护对象普查。
周期办理
-/
def check_ee2e672cd247_13 : Rule := ⟨.period, "漳州古城所在地县级人民政府", "定期", "开展保护对象普查"⟩
theorem rule_ee2e672cd247_13 (e : Evidence) :
    review check_ee2e672cd247_13 e = .complete ↔ fulfilled check_ee2e672cd247_13 e :=
  complete_iff check_ee2e672cd247_13 e
example : tests check_ee2e672cd247_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第五十条（节选）　法规公布后，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和漳州人大网、闽南日报上刊载。
及时办理
-/
def check_a97c2fdcdf8b_50 : Rule := ⟨.time, "法规公布后，法规文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报和漳州人大网、闽南日报上刊载"⟩
theorem rule_a97c2fdcdf8b_50 (e : Evidence) :
    review check_a97c2fdcdf8b_50 e = .complete ↔ fulfilled check_a97c2fdcdf8b_50 e :=
  complete_iff check_a97c2fdcdf8b_50 e
example : tests check_a97c2fdcdf8b_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第八条（节选）　市、县（区）人民政府应当及时掌握重点区域农产品产地土壤环境状况，
及时办理
-/
def check_14f6752e9731_8 : Rule := ⟨.time, "市、县（区）人民政府", "及时", "掌握重点区域农产品产地土壤环境状况"⟩
theorem rule_14f6752e9731_8 (e : Evidence) :
    review check_14f6752e9731_8 e = .complete ↔ fulfilled check_14f6752e9731_8 e :=
  complete_iff check_14f6752e9731_8 e
example : tests check_14f6752e9731_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第十三条（节选）　市、县（区）人民政府应当按照国家规定建立农药、肥料等农业投入品的包装废弃物和农用薄膜回收网络，
依指定依据办理
-/
def check_14f6752e9731_13 : Rule := ⟨.basis, "市、县（区）人民政府", "按照国家规定", "建立农药、肥料等农业投入品的包装废弃物和农用薄膜回收网络"⟩
theorem rule_14f6752e9731_13 (e : Evidence) :
    review check_14f6752e9731_13 e = .complete ↔ fulfilled check_14f6752e9731_13 e :=
  complete_iff check_14f6752e9731_13 e
example : tests check_14f6752e9731_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第十九条（节选）　对未利用地、复耕复垦土地等拟开垦为耕地、果园和其他种植食用农产品农用地的，农业农村、林业等主管部门应当会同生态环境、自然资源等主管部门开展农用地土壤污染状况调查，
会同办理
-/
def check_14f6752e9731_19 : Rule := ⟨.joint, "对未利用地、复耕复垦土地等拟开垦为耕地、果园和其他种植食用农产品农用地的，农业农村、林业等主管部门", "会同生态环境、自然资源等主管部门", "开展农用地土壤污染状况调查"⟩
theorem rule_14f6752e9731_19 (e : Evidence) :
    review check_14f6752e9731_19 e = .complete ↔ fulfilled check_14f6752e9731_19 e :=
  complete_iff check_14f6752e9731_19 e
example : tests check_14f6752e9731_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第二十条（节选）　石油、化工企业应当定期开展泄漏检测与修复。
周期办理
-/
def check_63f46cd41419_20 : Rule := ⟨.period, "石油、化工企业", "定期", "开展泄漏检测与修复"⟩
theorem rule_63f46cd41419_20 (e : Evidence) :
    review check_63f46cd41419_20 e = .complete ↔ fulfilled check_63f46cd41419_20 e :=
  complete_iff check_63f46cd41419_20 e
example : tests check_63f46cd41419_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第二十条（节选）　经安全检测不合格的，设置人应当立即整修或者拆除。
立即办理
-/
def check_5385b59c8073_20 : Rule := ⟨.time, "经安全检测不合格的，设置人", "立即", "整修或者拆除"⟩
theorem rule_5385b59c8073_20 (e : Evidence) :
    review check_5385b59c8073_20 e = .complete ↔ fulfilled check_5385b59c8073_20 e :=
  complete_iff check_5385b59c8073_20 e
example : tests check_5385b59c8073_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第二十二条（节选）　户外广告设施或者招牌残缺、污损的，设置人应当及时维修、更新或者拆除。
及时办理
-/
def check_5385b59c8073_22 : Rule := ⟨.time, "户外广告设施或者招牌残缺、污损的，设置人", "及时", "维修、更新或者拆除"⟩
theorem rule_5385b59c8073_22 (e : Evidence) :
    review check_5385b59c8073_22 e = .complete ↔ fulfilled check_5385b59c8073_22 e :=
  complete_iff check_5385b59c8073_22 e
example : tests check_5385b59c8073_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第十二条（节选）　市住房和城乡建设主管部门应当会同自然资源、生态环境、交通运输、水利、城市管理、气象等部门编制海绵城市建设技术导则。
会同办理
-/
def check_643663e2c9d1_12 : Rule := ⟨.joint, "市住房和城乡建设主管部门", "会同自然资源、生态环境、交通运输、水利、城市管理、气象等部门", "编制海绵城市建设技术导则"⟩
theorem rule_643663e2c9d1_12 (e : Evidence) :
    review check_643663e2c9d1_12 e = .complete ↔ fulfilled check_643663e2c9d1_12 e :=
  complete_iff check_643663e2c9d1_12 e
example : tests check_643663e2c9d1_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
