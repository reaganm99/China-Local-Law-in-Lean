import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第十六条（节选）　禁止违法占用耕地等建设人工湿地。
直接禁止行为
-/
def check_48e279dddc45_16 : Rule := ⟨.direct, "", "", "违法占用耕地等建设人工湿地"⟩
theorem rule_48e279dddc45_16 (e : Evidence) :
    review check_48e279dddc45_16 e = .conflict ↔ conflictFacts check_48e279dddc45_16 e :=
  conflict_iff check_48e279dddc45_16 e
example : tests check_48e279dddc45_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第十七条（节选）　在乌梁素海自治区级湿地水禽自然保护区等以水鸟为保护对象的自然保护地、重要栖息地，禁止从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动。
直接禁止行为
-/
def check_48e279dddc45_17 : Rule := ⟨.direct, "在乌梁素海自治区级湿地水禽自然保护区等以水鸟为保护对象的自然保护地、重要栖息地，", "", "从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动"⟩
theorem rule_48e279dddc45_17 (e : Evidence) :
    review check_48e279dddc45_17 e = .conflict ↔ conflictFacts check_48e279dddc45_17 e :=
  conflict_iff check_48e279dddc45_17 e
example : tests check_48e279dddc45_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第三十二条（节选）　禁止取用深层地下水用于农业灌溉。
直接禁止行为
-/
def check_48e279dddc45_32 : Rule := ⟨.direct, "", "", "取用深层地下水用于农业灌溉"⟩
theorem rule_48e279dddc45_32 (e : Evidence) :
    review check_48e279dddc45_32 e = .conflict ↔ conflictFacts check_48e279dddc45_32 e :=
  conflict_iff check_48e279dddc45_32 e
example : tests check_48e279dddc45_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第三十九条（节选）　禁止企业事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定直接或者间接向水体排放废水、污水。
直接禁止行为
-/
def check_48e279dddc45_39 : Rule := ⟨.direct, "", "", "企业事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定直接或者间接向水体排放废水、污水"⟩
theorem rule_48e279dddc45_39 (e : Evidence) :
    review check_48e279dddc45_39 e = .conflict ↔ conflictFacts check_48e279dddc45_39 e :=
  conflict_iff check_48e279dddc45_39 e
example : tests check_48e279dddc45_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第三十四条（节选）　市、旗县区人民政府农牧主管部门及其工作人员和负责农药检定工作的机构及其工作人员，不得参与农药生产、经营活动。
直接禁止行为
-/
def check_96e963d41a3b_34 : Rule := ⟨.direct, "市、旗县区人民政府农牧主管部门及其工作人员和负责农药检定工作的机构及其工作人员，", "", "参与农药生产、经营活动"⟩
theorem rule_96e963d41a3b_34 (e : Evidence) :
    review check_96e963d41a3b_34 e = .conflict ↔ conflictFacts check_96e963d41a3b_34 e :=
  conflict_iff check_96e963d41a3b_34 e
example : tests check_96e963d41a3b_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第十一条（节选）　禁止擅自在道路两侧和公共场地加工作业、设摊经营、散发经营性宣传单。
擅自行为限制
-/
def check_08783636acd4_11 : Rule := ⟨.unilateral, "", "擅自", "在道路两侧和公共场地加工作业、设摊经营、散发经营性宣传单"⟩
theorem rule_08783636acd4_11 (e : Evidence) :
    review check_08783636acd4_11 e = .conflict ↔ conflictFacts check_08783636acd4_11 e :=
  conflict_iff check_08783636acd4_11 e
example : tests check_08783636acd4_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第十二条（节选）　禁止在临街建筑物、构筑物迎街外墙上增设门、窗或者拆改门、窗。
直接禁止行为
-/
def check_08783636acd4_12 : Rule := ⟨.direct, "", "", "在临街建筑物、构筑物迎街外墙上增设门、窗或者拆改门、窗"⟩
theorem rule_08783636acd4_12 (e : Evidence) :
    review check_08783636acd4_12 e = .conflict ↔ conflictFacts check_08783636acd4_12 e :=
  conflict_iff check_08783636acd4_12 e
example : tests check_08783636acd4_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第二十四条（节选）　城市建成区内禁止饲养家畜家禽。
直接禁止行为
-/
def check_08783636acd4_24 : Rule := ⟨.direct, "城市建成区内", "", "饲养家畜家禽"⟩
theorem rule_08783636acd4_24 (e : Evidence) :
    review check_08783636acd4_24 e = .conflict ↔ conflictFacts check_08783636acd4_24 e :=
  conflict_iff check_08783636acd4_24 e
example : tests check_08783636acd4_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第二十四条（节选）　禁止在渠沟道旱台进行植树、种草以外的其他耕作行为。
直接禁止行为
-/
def check_846b11b91c01_24 : Rule := ⟨.direct, "", "", "在渠沟道旱台进行植树、种草以外的其他耕作行为"⟩
theorem rule_846b11b91c01_24 (e : Evidence) :
    review check_846b11b91c01_24 e = .conflict ↔ conflictFacts check_846b11b91c01_24 e :=
  conflict_iff check_846b11b91c01_24 e
example : tests check_846b11b91c01_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第十四条（节选）　禁止在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_53f7e8d3f7b3_14 : Rule := ⟨.direct, "", "", "在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目"⟩
theorem rule_53f7e8d3f7b3_14 (e : Evidence) :
    review check_53f7e8d3f7b3_14 e = .conflict ↔ conflictFacts check_53f7e8d3f7b3_14 e :=
  conflict_iff check_53f7e8d3f7b3_14 e
example : tests check_53f7e8d3f7b3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
