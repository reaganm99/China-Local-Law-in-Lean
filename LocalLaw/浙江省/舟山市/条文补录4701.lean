import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第三十六条（节选）　市人民政府应当根据物业服务等级标准等因素，依法制定相应的等级基准价及浮动幅度，并每三年至少组织一次评估，根据评估情况及时调整、公布。
层级履行核对
-/
def check_74c4a0b62f43_36 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "根据物业服务等级标准等因素，依法制定相应的等级基准价及浮动幅度，并每三年至少组织一次评估，根据评估情况及时调整、公布"⟩
theorem rule_74c4a0b62f43_36 (e : Evidence) :
    review check_74c4a0b62f43_36 e = .differentLevel ↔
    (e check_74c4a0b62f43_36).area = .yes ∧ ∃ k, (e check_74c4a0b62f43_36).category = some k ∧
      k ∉ check_74c4a0b62f43_36.named := other_level_iff check_74c4a0b62f43_36 e
example : tests check_74c4a0b62f43_36 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第七条（节选）　市、县（区）人民政府应当在全社会弘扬崇尚科学、尊重人才、勇于创新的社会风尚，营造激励创新、宽容失败的社会氛围。
层级履行核对
-/
def check_f721f1f9ba54_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在全社会弘扬崇尚科学、尊重人才、勇于创新的社会风尚，营造激励创新、宽容失败的社会氛围"⟩
theorem rule_f721f1f9ba54_7 (e : Evidence) :
    review check_f721f1f9ba54_7 e = .differentLevel ↔
    (e check_f721f1f9ba54_7).area = .yes ∧ ∃ k, (e check_f721f1f9ba54_7).category = some k ∧
      k ∉ check_f721f1f9ba54_7.named := other_level_iff check_f721f1f9ba54_7 e
example : tests check_f721f1f9ba54_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十二条（节选）　市、县（区）人民政府应当创造条件，支持境内外企业、高等院校、科研机构等在本市依法设立各类科研机构，从事科学技术研究开发和成果产业化活动。
层级履行核对
-/
def check_f721f1f9ba54_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "创造条件，支持境内外企业、高等院校、科研机构等在本市依法设立各类科研机构，从事科学技术研究开发和成果产业化活动"⟩
theorem rule_f721f1f9ba54_12 (e : Evidence) :
    review check_f721f1f9ba54_12 e = .differentLevel ↔
    (e check_f721f1f9ba54_12).area = .yes ∧ ∃ k, (e check_f721f1f9ba54_12).category = some k ∧
      k ∉ check_f721f1f9ba54_12.named := other_level_iff check_f721f1f9ba54_12 e
example : tests check_f721f1f9ba54_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第三十三条（节选）　市、县（区）人民政府应当保障企业按规定享受研发费用加计扣除、高新技术企业所得税优惠、技术开发和转让等税收优惠政策。
层级履行核对
-/
def check_f721f1f9ba54_33 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "保障企业按规定享受研发费用加计扣除、高新技术企业所得税优惠、技术开发和转让等税收优惠政策"⟩
theorem rule_f721f1f9ba54_33 (e : Evidence) :
    review check_f721f1f9ba54_33 e = .differentLevel ↔
    (e check_f721f1f9ba54_33).area = .yes ∧ ∃ k, (e check_f721f1f9ba54_33).category = some k ∧
      k ∉ check_f721f1f9ba54_33.named := other_level_iff check_f721f1f9ba54_33 e
example : tests check_f721f1f9ba54_33 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第三十四条（节选）　市、县（区）人民政府应当引导建立多元化科技投融资体系,吸引国内外创业投资基金、股权投资基金和运营机构落地，支持有条件的科技型企业采取上市、挂牌、发行各类债务融资工具等多种形式进行融资。
层级履行核对
-/
def check_f721f1f9ba54_34 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "引导建立多元化科技投融资体系,吸引国内外创业投资基金、股权投资基金和运营机构落地，支持有条件的科技型企业采取上市、挂牌、发行各类债务融资工具等多种形式进行融资"⟩
theorem rule_f721f1f9ba54_34 (e : Evidence) :
    review check_f721f1f9ba54_34 e = .differentLevel ↔
    (e check_f721f1f9ba54_34).area = .yes ∧ ∃ k, (e check_f721f1f9ba54_34).category = some k ∧
      k ∉ check_f721f1f9ba54_34.named := other_level_iff check_f721f1f9ba54_34 e
example : tests check_f721f1f9ba54_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
