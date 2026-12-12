import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四十九条（节选）　处置建筑垃圾的单位，应当按照规定向市城市管理行政主管部门申请办理许可证，经批准后，方可从事建筑垃圾的处置。
事前手续条件分支
-/
def check_96bfb17d468d_49 : Rule := ⟨"处置建筑垃圾的单位，应当按照规定向市城市管理行政主管部门申请办理许可证，", .prerequisite, "批准", .approval, "从事建筑垃圾的处置"⟩
theorem rule_96bfb17d468d_49 (e : Evidence) :
    review check_96bfb17d468d_49 e = .satisfied ↔ completed check_96bfb17d468d_49 e :=
  completed_iff check_96bfb17d468d_49 e
example : tests check_96bfb17d468d_49 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第八十五条（节选）　利用物业服务区域内业主共有的道路或者其他场地设置临时停车场的，机动车停放服务收费标准应当经本条例第二十二条规定比例的业主同意。
必经手续要求
-/
def check_0297df22a88d_85 : Rule := ⟨"利用物业服务区域内业主共有的道路或者其他场地设置临时停车场的，机动车停放服务收费标准", .duty, "本条例第二十二条规定比例的业主同意", .consent, ""⟩
theorem rule_0297df22a88d_85 (e : Evidence) :
    review check_0297df22a88d_85 e = .satisfied ↔ completed check_0297df22a88d_85 e :=
  completed_iff check_0297df22a88d_85 e
example : tests check_0297df22a88d_85 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
