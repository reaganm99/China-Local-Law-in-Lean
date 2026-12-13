import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第八十四条（节选）　（一）共用部位，是指房屋承重结构、房屋主体结构、公共门厅、公共走廊、公共楼梯间、内天井、户外墙壁、屋面、传达室、治安监控室、消防监控室等；
地方文件明列术语与完整释义
-/
def check_59faf37ad97a_84 : Rule :=
  ⟨"共用部位", "房屋承重结构、房屋主体结构、公共门厅、公共走廊、公共楼梯间、内天井、户外墙壁、屋面、传达室、治安监控室、消防监控室等"⟩
theorem rule_59faf37ad97a_84 (e : Review) :
    assess check_59faf37ad97a_84 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_59faf37ad97a_84.term = .yes ∧
      ((e.description check_59faf37ad97a_84.meaning = .yes ∧ e.usage check_59faf37ad97a_84.term = .no) ∨
       (e.description check_59faf37ad97a_84.meaning = .no ∧ e.usage check_59faf37ad97a_84.term = .yes)) :=
  conflict_iff check_59faf37ad97a_84 e
example : tests check_59faf37ad97a_84 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
