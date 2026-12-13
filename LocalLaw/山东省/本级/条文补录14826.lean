import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第二十五条（节选）　县级以上人民政府文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以依法组织专家评审和公示，根据专家评审委员会的审议意见和公示结果认定代表性传承人，并将代表性传承人名单向社会公布。
选项中的两项关联记录
-/
def check_362e5db5185c_25 : Rule :=
  ⟨"县级以上人民政府文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以依法组织专家评审和公示，根据专家评审委员会的审议意见和公示结果认定代表性传承人，并将代表性传承人名单向社会公布。", .option, "依法组织专家评审和公示，根据专家评审委员会的审议意见和公示结果认定代表性传承人", "将代表性传承人名单向社会公布"⟩
theorem rule_362e5db5185c_25 (e : Evidence)
    (hs : e.scope check_362e5db5185c_25.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_362e5db5185c_25 e = .optionTaken ↔
      e.recorded check_362e5db5185c_25.first = .yes ∧ e.recorded check_362e5db5185c_25.second = .yes :=
  complete_iff check_362e5db5185c_25 e hs hm
example : tests check_362e5db5185c_25 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第五十五条（节选）　未成年犯管教所应当对未成年犯加强法治教育，并根据实际情况对其进行职业教育。
义务中的两项关联记录
-/
def check_0384efc776c0_55 : Rule :=
  ⟨"未成年犯管教所应当对未成年犯加强法治教育，并根据实际情况对其进行职业教育。", .duty, "对未成年犯加强法治教育", "根据实际情况对其进行职业教育"⟩
theorem rule_0384efc776c0_55 (e : Evidence)
    (hs : e.scope check_0384efc776c0_55.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_0384efc776c0_55 e = .both ↔
      e.recorded check_0384efc776c0_55.first = .yes ∧ e.recorded check_0384efc776c0_55.second = .yes :=
  complete_iff check_0384efc776c0_55 e hs hm
example : tests check_0384efc776c0_55 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
