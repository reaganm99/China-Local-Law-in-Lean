import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十八条（节选）　自贸试验区全面对接粤港澳大湾区，深度参与内地与香港、澳门建立更紧密经贸关系安排合作。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对自贸试验区参与的内地经贸合作安排。第一项取「香港」这类主体或条件，第二项取「更紧密经贸关系安排」这类对应事项。
def listedPair_c0adb6b0108b_48 (scope item : String) : Bool :=
  (["香港", "澳门"] : List String).contains scope && (["更紧密经贸关系安排"] : List String).contains item
theorem rule_c0adb6b0108b_48 (s i : String) :
    listedPair_c0adb6b0108b_48 s i = true ↔ s ∈ (["香港", "澳门"] : List String) ∧ i ∈ (["更紧密经贸关系安排"] : List String) := by
  simp only [listedPair_c0adb6b0108b_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c0adb6b0108b_48 "香港" "更紧密经贸关系安排" = true := by decide
example : listedPair_c0adb6b0108b_48 "澳门" "更紧密经贸关系安排" = true := by decide
example : listedPair_c0adb6b0108b_48 "香港" "未列事项" = false := by decide
example : listedPair_c0adb6b0108b_48 "未列对象" "更紧密经贸关系安排" = false := by decide

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三条（节选）　北部湾经济区立足北部湾，面向东南亚，服务西南、华南和中南，以构建面向东盟开放合作示范区、广西高水平开放高质量发展引领区、西部陆海新通道门户枢纽和"一带一路"有机衔接的重要国际区域经济合作区为目标，建设中国---东盟开放合作的物流基地、商贸基地、加工制造基地和信息交流中心。
区域协作及地方政策中明确对应的对象与事项
-/
-- 仅核服务区域。第一项取「北部湾经济区」这类主体或条件，第二项取「西南」这类对应事项。
def listedPair_2448ebc1a6ee_3 (scope item : String) : Bool :=
  (["北部湾经济区"] : List String).contains scope && (["西南", "华南", "中南"] : List String).contains item
theorem rule_2448ebc1a6ee_3 (s i : String) :
    listedPair_2448ebc1a6ee_3 s i = true ↔ s ∈ (["北部湾经济区"] : List String) ∧ i ∈ (["西南", "华南", "中南"] : List String) := by
  simp only [listedPair_2448ebc1a6ee_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2448ebc1a6ee_3 "北部湾经济区" "西南" = true := by decide
example : listedPair_2448ebc1a6ee_3 "北部湾经济区" "中南" = true := by decide
example : listedPair_2448ebc1a6ee_3 "北部湾经济区" "未列事项" = false := by decide
example : listedPair_2448ebc1a6ee_3 "未列对象" "中南" = false := by decide

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五十七条（节选）　自治区构建科技创新领域开放发展新格局，提升科技合作能力，拓展科技创新对外开放合作。参与全球科技创新治理与区域合作任务，深化以区域全面经济伙伴关系协定成员国以及"一带一路"沿线国家和地区等为重点的对外科技开放合作，加强与粤港澳大湾区以及其他科技创新发展较快区域的科技创新合作。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对自治区拓展科技合作和参与治理的领域。第一项取「自治区」这类主体或条件，第二项取「科技创新对外开放合作」这类对应事项。
def listedPair_54b7a84fb807_57 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["科技创新对外开放合作", "全球科技创新治理"] : List String).contains item
theorem rule_54b7a84fb807_57 (s i : String) :
    listedPair_54b7a84fb807_57 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["科技创新对外开放合作", "全球科技创新治理"] : List String) := by
  simp only [listedPair_54b7a84fb807_57, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_54b7a84fb807_57 "自治区" "科技创新对外开放合作" = true := by decide
example : listedPair_54b7a84fb807_57 "自治区" "全球科技创新治理" = true := by decide
example : listedPair_54b7a84fb807_57 "自治区" "未列事项" = false := by decide
example : listedPair_54b7a84fb807_57 "未列对象" "全球科技创新治理" = false := by decide

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二十条（节选）　台湾农业技术人员、经营管理人员到农业合作试验区从业的，享受自治区和玉林市规定的相关优惠待遇。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限到区从业的台湾人员适用优惠的身份和区域条件。第一项取「台湾农业技术人员」这类主体或条件，第二项取「农业合作试验区」这类对应事项。
def listedPair_f121466f2ac8_20 (scope item : String) : Bool :=
  (["台湾农业技术人员", "经营管理人员"] : List String).contains scope && (["农业合作试验区"] : List String).contains item
theorem rule_f121466f2ac8_20 (s i : String) :
    listedPair_f121466f2ac8_20 s i = true ↔ s ∈ (["台湾农业技术人员", "经营管理人员"] : List String) ∧ i ∈ (["农业合作试验区"] : List String) := by
  simp only [listedPair_f121466f2ac8_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f121466f2ac8_20 "台湾农业技术人员" "农业合作试验区" = true := by decide
example : listedPair_f121466f2ac8_20 "经营管理人员" "农业合作试验区" = true := by decide
example : listedPair_f121466f2ac8_20 "台湾农业技术人员" "未列事项" = false := by decide
example : listedPair_f121466f2ac8_20 "未列对象" "农业合作试验区" = false := by decide

end LocalLaw.Supplement
