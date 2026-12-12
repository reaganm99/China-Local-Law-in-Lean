import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第五十五条（节选）　实施行政处罚时，应当告知当事人行政处罚的依据、理由、标准，
同一记录办理事项核对
-/
def check_7431e7d7edf4_55 : Rule :=
  ⟨"实施行政处罚时，应当", false, .actInform, "当事人行政处罚的依据、理由、标准"⟩
theorem rule_7431e7d7edf4_55 (e : Evidence) :
    review check_7431e7d7edf4_55 e = .matched ↔ backed check_7431e7d7edf4_55 e :=
  matched_iff check_7431e7d7edf4_55 e
example : tests check_7431e7d7edf4_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第九条（节选）　管理责任人应当建立健全生活垃圾分类日常管理制度，
同一记录办理事项核对
-/
def check_89320eefb500_9 : Rule :=
  ⟨"管理责任人应当", false, .actBuildAndImprove, "生活垃圾分类日常管理制度"⟩
theorem rule_89320eefb500_9 (e : Evidence) :
    review check_89320eefb500_9 e = .matched ↔ backed check_89320eefb500_9 e :=
  matched_iff check_89320eefb500_9 e
example : tests check_89320eefb500_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第十四条（节选）　生活垃圾分类管理责任人应当设置生活垃圾收集容器归集点，
同一记录办理事项核对
-/
def check_89320eefb500_14 : Rule :=
  ⟨"生活垃圾分类管理责任人应当", false, .actSetUp, "生活垃圾收集容器归集点"⟩
theorem rule_89320eefb500_14 (e : Evidence) :
    review check_89320eefb500_14 e = .matched ↔ backed check_89320eefb500_14 e :=
  matched_iff check_89320eefb500_14 e
example : tests check_89320eefb500_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
