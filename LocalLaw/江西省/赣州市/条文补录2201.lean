import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三条（节选）　市人民代表大会会议每年至少举行一次，一般于每年第一季度举行，会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_f0f6c9e5c15a_3 : Rule := ⟨"市人民代表大会会议每年至少举行一次，一般于每年第一季度举行，会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_f0f6c9e5c15a_3 (e : Evidence) :
    review check_f0f6c9e5c15a_3 e = .missing ↔ gap check_f0f6c9e5c15a_3 e :=
  gap_iff check_f0f6c9e5c15a_3 e
example : tests check_f0f6c9e5c15a_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第二十三条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_f0f6c9e5c15a_23 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_f0f6c9e5c15a_23 (e : Evidence) :
    review check_f0f6c9e5c15a_23 e = .missing ↔ gap check_f0f6c9e5c15a_23 e :=
  gap_iff check_f0f6c9e5c15a_23 e
example : tests check_f0f6c9e5c15a_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第十一条（节选）　对小型停车设施项目和利用自有土地建设的停车设施项目实行备案制，具体办法由市人民政府制定。
制定编制主体
-/
def check_c3134cfab60c_11 : Rule := ⟨"对小型停车设施项目和利用自有土地建设的停车设施项目实行备案制，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_c3134cfab60c_11 (e : Evidence) :
    review check_c3134cfab60c_11 e = .missing ↔ gap check_c3134cfab60c_11 e :=
  gap_iff check_c3134cfab60c_11 e
example : tests check_c3134cfab60c_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第二条（节选）　实行城市化管理区域的具体范围，由县级以上人民政府确定并向社会公布。
决定审批主体
-/
def check_cbe634df6daf_2 : Rule := ⟨"实行城市化管理区域的具体范围，", "县级以上人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_cbe634df6daf_2 (e : Evidence) :
    review check_cbe634df6daf_2 e = .missing ↔ gap check_cbe634df6daf_2 e :=
  gap_iff check_cbe634df6daf_2 e
example : tests check_cbe634df6daf_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第三十二条（节选）　城市建筑退让红线公共服务区域范围内的市政公用设施、环境卫生、园林绿化的日常管理维护和市容秩序由城市管理主管部门负责。
办理管理主体
-/
def check_cbe634df6daf_32 : Rule := ⟨"城市建筑退让红线公共服务区域范围内的市政公用设施、环境卫生、园林绿化的日常管理维护和市容秩序", "城市管理主管部门", .administer, "负责", false, false⟩
theorem rule_cbe634df6daf_32 (e : Evidence) :
    review check_cbe634df6daf_32 e = .missing ↔ gap check_cbe634df6daf_32 e :=
  gap_iff check_cbe634df6daf_32 e
example : tests check_cbe634df6daf_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第三十条（节选）　城市管理主管部门对本行政区域内公共的新能源汽车充电专用停车位进行统筹管理，具体管理办法由市人民政府制定，
制定编制主体
-/
def check_f0eecf66679a_30 : Rule := ⟨"城市管理主管部门对本行政区域内公共的新能源汽车充电专用停车位进行统筹管理，具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f0eecf66679a_30 (e : Evidence) :
    review check_f0eecf66679a_30 e = .missing ↔ gap check_f0eecf66679a_30 e :=
  gap_iff check_f0eecf66679a_30 e
example : tests check_f0eecf66679a_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
