import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第三条（节选）　在自治州行政区域内开展伊犁马品种培育、遗传改良、繁育养殖、疫病防控、性能测定、调教训练、赛事组织、产品加工、文化旅游、市场交易、科学研究等活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_9a4910c22a0c_3 : Rule :=
  ⟨some "在自治州行政区域内", "开展伊犁马品种培育、遗传改良、繁育养殖、疫病防控、性能测定、调教训练、赛事组织、产品加工、文化旅游、市场交易、科学研究等活动", .direct, "本条例", false⟩
theorem rule_9a4910c22a0c_3 (e : Evidence) :
    review check_9a4910c22a0c_3 e = expected check_9a4910c22a0c_3 ↔ applies check_9a4910c22a0c_3 e :=
  conclusion_iff check_9a4910c22a0c_3 e
example : tests check_9a4910c22a0c_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二条（节选）　本条例适用于自治州行政区域内（含塔城、阿勒泰地区）全域旅游的发展规划与产业融合发展、设施建设与服务保障、资源保护与开发、产业宣传与促进、市场规范、安全与应急救援等活动。
独立分句的直接适用与事项核对
-/
def check_9fa4ed44f19b_2 : Rule :=
  ⟨some "自治州行政区域内", "（含塔城、阿勒泰地区）全域旅游的发展规划与产业融合发展、设施建设与服务保障、资源保护与开发、产业宣传与促进、市场规范、安全与应急救援等活动", .direct, "本条例", false⟩
theorem rule_9fa4ed44f19b_2 (e : Evidence) :
    review check_9fa4ed44f19b_2 e = expected check_9fa4ed44f19b_2 ↔ applies check_9fa4ed44f19b_2 e :=
  conclusion_iff check_9fa4ed44f19b_2 e
example : tests check_9fa4ed44f19b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第二条（节选）　在新疆黑蜂遗传资源保护区内从事保护、建设管理及其相关活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_08700f950505_2 : Rule :=
  ⟨none, "在新疆黑蜂遗传资源保护区内从事保护、建设管理及其相关活动", .direct, "本条例", false⟩
theorem rule_08700f950505_2 (e : Evidence) :
    review check_08700f950505_2 e = expected check_08700f950505_2 ↔ applies check_08700f950505_2 e :=
  conclusion_iff check_08700f950505_2 e
example : tests check_08700f950505_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第二条（节选）　自治州行政区域内天然水域及河道性水库的渔业资源保护与管理、水生动植物增殖及其水域保护适用本条例。
独立分句的直接适用与事项核对
-/
def check_44a28eeead2a_2 : Rule :=
  ⟨some "自治州行政区域内", "天然水域及河道性水库的渔业资源保护与管理、水生动植物增殖及其水域保护", .direct, "本条例", false⟩
theorem rule_44a28eeead2a_2 (e : Evidence) :
    review check_44a28eeead2a_2 e = expected check_44a28eeead2a_2 ↔ applies check_44a28eeead2a_2 e :=
  conclusion_iff check_44a28eeead2a_2 e
example : tests check_44a28eeead2a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第二条（节选）　在库鲁斯台草原从事草原规划、建设、保护、利用和管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_29e59cab8284_2 : Rule :=
  ⟨none, "在库鲁斯台草原从事草原规划、建设、保护、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_29e59cab8284_2 (e : Evidence) :
    review check_29e59cab8284_2 e = expected check_29e59cab8284_2 ↔ applies check_29e59cab8284_2 e :=
  conclusion_iff check_29e59cab8284_2 e
example : tests check_29e59cab8284_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
