import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第四条（节选）　继续教育实行统一规划，分级、分类管理，坚持理论联系实际、按需施教、讲求实效、创新提高的原则。
多项原则分项复核
-/
def check_57e0f1838940_4 : Rule :=
  ⟨"继续教育实行统一规划，分级、分类管理，", "坚持", "理论联系实际", "按需施教", ["讲求实效", "创新提高"]⟩
theorem rule_57e0f1838940_4 (e : Evidence) :
    review check_57e0f1838940_4 e = .met ↔ confirmed check_57e0f1838940_4 e :=
  met_iff check_57e0f1838940_4 e
example : tests check_57e0f1838940_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第六条（节选）　农业机械安全监理工作实行有利于农业生产、方便农民群众、确保安全作业的原则。
多项原则分项复核
-/
def check_b1ab13f06661_6 : Rule :=
  ⟨"农业机械安全监理工作", "实行", "有利于农业生产", "方便农民群众", ["确保安全作业"]⟩
theorem rule_b1ab13f06661_6 (e : Evidence) :
    review check_b1ab13f06661_6 e = .met ↔ confirmed check_b1ab13f06661_6 e :=
  met_iff check_b1ab13f06661_6 e
example : tests check_b1ab13f06661_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_bffa01816302_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_bffa01816302_4 (e : Evidence) :
    review check_bffa01816302_4 e = .met ↔ confirmed check_bffa01816302_4 e :=
  met_iff check_bffa01816302_4 e
example : tests check_bffa01816302_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第四条（节选）　自治区国家安全工作坚持统筹兼顾、预防为主、标本兼治、专群结合、共同安全的原则，
多项原则分项复核
-/
def check_3eae60db6476_4 : Rule :=
  ⟨"自治区国家安全工作", "坚持", "统筹兼顾", "预防为主", ["标本兼治", "专群结合", "共同安全"]⟩
theorem rule_3eae60db6476_4 (e : Evidence) :
    review check_3eae60db6476_4 e = .met ↔ confirmed check_3eae60db6476_4 e :=
  met_iff check_3eae60db6476_4 e
example : tests check_3eae60db6476_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第七条（节选）　自治区人民政府农业农村主管部门会同市场监督管理、生态环境等部门，按照科学布局、集中屠宰、有利流通、方便群众的原则，
多项原则分项复核
-/
def check_fa1568400a61_7 : Rule :=
  ⟨"自治区人民政府农业农村主管部门会同市场监督管理、生态环境等部门，", "按照", "科学布局", "集中屠宰", ["有利流通", "方便群众"]⟩
theorem rule_fa1568400a61_7 (e : Evidence) :
    review check_fa1568400a61_7 e = .met ↔ confirmed check_fa1568400a61_7 e :=
  met_iff check_fa1568400a61_7 e
example : tests check_fa1568400a61_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
