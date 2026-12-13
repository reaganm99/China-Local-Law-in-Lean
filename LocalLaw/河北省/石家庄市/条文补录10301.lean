import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四十三条（节选）　市、县级人民政府应当培育和引进人才专业化服务机构，可以采取政府购买服务的方式，推进人才选聘、培训、测评等技术性工作向专业组织和服务机构转移，为人才提供个性化、多样化服务。
义务和选项分句分别核对
-/
def check_39923fbda589_43 : Rule :=
  ⟨⟨"市、县级人民政府", .duty, "培育和引进人才专业化服务机构"⟩, ⟨"", .option, "采取政府购买服务的方式，推进人才选聘、培训、测评等技术性工作向专业组织和服务机构转移，为人才提供个性化、多样化服务"⟩⟩
theorem rule_39923fbda589_43 (a b : Evidence) :
    verified check_39923fbda589_43.first a (review check_39923fbda589_43 a b).1 ∧
    verified check_39923fbda589_43.second b (review check_39923fbda589_43 a b).2 :=
  verified_pair check_39923fbda589_43 a b
example : tests check_39923fbda589_43 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第八条（节选）　城乡建设应当按照供热专项规划预留热源、热网、热力站等供热设施的建设用地或者空间，任何单位和个人不得擅自占用或者改变其用途。
义务和禁令分句分别核对
-/
def check_9320edbd03ef_8 : Rule :=
  ⟨⟨"城乡建设", .duty, "按照供热专项规划预留热源、热网、热力站等供热设施的建设用地或者空间"⟩, ⟨"任何单位和个人", .ban, "擅自占用或者改变其用途"⟩⟩
theorem rule_9320edbd03ef_8 (a b : Evidence) :
    verified check_9320edbd03ef_8.first a (review check_9320edbd03ef_8 a b).1 ∧
    verified check_9320edbd03ef_8.second b (review check_9320edbd03ef_8 a b).2 :=
  verified_pair check_9320edbd03ef_8 a b
example : tests check_9320edbd03ef_8 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第十条（节选）　编制城市排水专业规划，应当预留泵站、养护班点、污泥转运站、污泥最终处置设施等城市公共排水设施的建设用地；建设用地一经确定，不得侵占或擅自改变用途。
义务和禁令分句分别核对
-/
def check_8af34adee6d2_10 : Rule :=
  ⟨⟨"编制城市排水专业规划，", .duty, "预留泵站、养护班点、污泥转运站、污泥最终处置设施等城市公共排水设施的建设用地"⟩, ⟨"建设用地一经确定，", .ban, "侵占或擅自改变用途"⟩⟩
theorem rule_8af34adee6d2_10 (a b : Evidence) :
    verified check_8af34adee6d2_10.first a (review check_8af34adee6d2_10 a b).1 ∧
    verified check_8af34adee6d2_10.second b (review check_8af34adee6d2_10 a b).2 :=
  verified_pair check_8af34adee6d2_10 a b
example : tests check_8af34adee6d2_10 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
