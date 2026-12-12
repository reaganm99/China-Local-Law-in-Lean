import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第二十八条（节选）　市、县（市、区）人民政府可以在主要街道两侧、广场等公共场所划定禁止从事修车、洗车、有油烟餐饮、废品收购、出售沙石等行业的区域，并对外公布。
层级权限核对
-/
def check_b059d200837b_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "在主要街道两侧、广场等公共场所划定禁止从事修车、洗车、有油烟餐饮、废品收购、出售沙石等行业的区域，并对外公布"⟩
theorem rule_b059d200837b_28 (e : Evidence) :
    review check_b059d200837b_28 e = .differentLevel ↔
    (e check_b059d200837b_28).area = .yes ∧ ∃ k, (e check_b059d200837b_28).category = some k ∧
      k ∉ check_b059d200837b_28.named := other_level_iff check_b059d200837b_28 e
example : tests check_b059d200837b_28 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当对实行区域性整体保护的特定区域，在政策优惠、资金投入和基础设施建设等方面给予支持和保障。
层级履行核对
-/
def check_1b8a3df69929_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对实行区域性整体保护的特定区域，在政策优惠、资金投入和基础设施建设等方面给予支持和保障"⟩
theorem rule_1b8a3df69929_23 (e : Evidence) :
    review check_1b8a3df69929_23 e = .differentLevel ↔
    (e check_1b8a3df69929_23).area = .yes ∧ ∃ k, (e check_1b8a3df69929_23).category = some k ∧
      k ∉ check_1b8a3df69929_23.named := other_level_iff check_1b8a3df69929_23 e
example : tests check_1b8a3df69929_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当对技艺代表人给予适当补助、资助，在展示平台、场地等方面提供支持；
层级履行核对
-/
def check_1b8a3df69929_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对技艺代表人给予适当补助、资助，在展示平台、场地等方面提供支持"⟩
theorem rule_1b8a3df69929_27 (e : Evidence) :
    review check_1b8a3df69929_27 e = .differentLevel ↔
    (e check_1b8a3df69929_27).area = .yes ∧ ∃ k, (e check_1b8a3df69929_27).category = some k ∧
      k ∉ check_1b8a3df69929_27.named := other_level_iff check_1b8a3df69929_27 e
example : tests check_1b8a3df69929_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当培育陶瓷文化旅游新业态，加大对已有陶瓷文化景区的投入，创建陶瓷文化旅游消费集聚区、文化产业和旅游产业融合示范区，打造以陶瓷文化为核心的系列旅游衍生产品。
层级履行核对
-/
def check_1b8a3df69929_42 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "培育陶瓷文化旅游新业态，加大对已有陶瓷文化景区的投入，创建陶瓷文化旅游消费集聚区、文化产业和旅游产业融合示范区，打造以陶瓷文化为核心的系列旅游衍生产品"⟩
theorem rule_1b8a3df69929_42 (e : Evidence) :
    review check_1b8a3df69929_42 e = .differentLevel ↔
    (e check_1b8a3df69929_42).area = .yes ∧ ∃ k, (e check_1b8a3df69929_42).category = some k ∧
      k ∉ check_1b8a3df69929_42.named := other_level_iff check_1b8a3df69929_42 e
example : tests check_1b8a3df69929_42 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第四十三条（节选）　市、县（市、区）人民政府文化旅游主管部门应当将陶瓷文化列为本地旅游形象宣传内容,开发旅游项目，完善陶瓷文化景区旅游配套设施，培育陶瓷文化旅游品牌，促进陶瓷文化旅游融合发展。
层级履行核对
-/
def check_1b8a3df69929_43 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "文化旅游主管部门"), false, .duty, "将陶瓷文化列为本地旅游形象宣传内容,开发旅游项目，完善陶瓷文化景区旅游配套设施，培育陶瓷文化旅游品牌，促进陶瓷文化旅游融合发展"⟩
theorem rule_1b8a3df69929_43 (e : Evidence) :
    review check_1b8a3df69929_43 e = .differentLevel ↔
    (e check_1b8a3df69929_43).area = .yes ∧ ∃ k, (e check_1b8a3df69929_43).category = some k ∧
      k ∉ check_1b8a3df69929_43.named := other_level_iff check_1b8a3df69929_43 e
example : tests check_1b8a3df69929_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
