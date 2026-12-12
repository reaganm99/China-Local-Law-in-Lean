import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二十八条（节选）　因发展、民生、安全、环境保护、卫生、资源分布等原因需要独立选址的国家、省重点建设项目，应当依法向城乡规划主管部门提交规划选址可行性专题论证报告并上报城乡规划委员会进行评审，
报告报送要求
-/
def check_f83da281729f_28 : Rule := ⟨"因发展、民生、安全、环境保护、卫生、资源分布等原因需要独立选址的国家、省重点建设项目，", some "依法", "向城乡规划主管部门", none, .report, "提交", "规划选址可行性专题论证报告并上报城乡规划委员会进行评审"⟩
theorem rule_f83da281729f_28 (e : Evidence) :
    review check_f83da281729f_28 e = .missing ↔ gap check_f83da281729f_28 e :=
  gap_iff check_f83da281729f_28 e
example : tests check_f83da281729f_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第十五条（节选）　改变居住住宅用途，用于餐饮、生产加工储存、歌舞娱乐休闲、校外培训教育、日租房、婚庆用房等经营活动的，经营者应当向行业主管部门告知，
通知告知要求
-/
def check_c95a34ffa890_15 : Rule := ⟨"改变居住住宅用途，用于餐饮、生产加工储存、歌舞娱乐休闲、校外培训教育、日租房、婚庆用房等经营活动的，经营者", none, "向行业主管部门", none, .notify, "告知", ""⟩
theorem rule_c95a34ffa890_15 (e : Evidence) :
    review check_c95a34ffa890_15 e = .missing ↔ gap check_c95a34ffa890_15 e :=
  gap_iff check_c95a34ffa890_15 e
example : tests check_c95a34ffa890_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第八条（节选）　生态环境行政主管部门应当公开举报方式，
公示公开要求
-/
def check_3fd96715f185_8 : Rule := ⟨"生态环境行政主管部门", none, "", none, .publish, "公开", "举报方式"⟩
theorem rule_3fd96715f185_8 (e : Evidence) :
    review check_3fd96715f185_8 e = .missing ↔ gap check_3fd96715f185_8 e :=
  gap_iff check_3fd96715f185_8 e
example : tests check_3fd96715f185_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
