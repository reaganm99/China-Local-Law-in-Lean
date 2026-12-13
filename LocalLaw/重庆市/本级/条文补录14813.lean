import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第七十四条（节选）　两个以上司法机关对同一土地房屋权利进行查封的，登记机构应当为先送达协助执行通知书的司法机关办理查封登记，对后送达协助执行通知书的司法机关办理轮候查封登记，并书面告知其该土地房屋权利已被其他司法机关查封的事实及查封的有关情况。
条件与规范方向核对
-/
def check_093e81c0475a_74 : Rule :=
  ⟨"两个以上司法机关对同一土地房屋权利进行查封", .condition, "登记机构", .duty, "为先送达协助执行通知书的司法机关办理查封登记，对后送达协助执行通知书的司法机关办理轮候查封登记，并书面告知其该土地房屋权利已被其他司法机关查封的事实及查封的有关情况"⟩
theorem rule_093e81c0475a_74 (e : Evidence) :
    (review check_093e81c0475a_74 e = .missing ∨ review check_093e81c0475a_74 e = .prohibited) ↔
    conflict check_093e81c0475a_74 e := conflict_iff check_093e81c0475a_74 e
example : tests check_093e81c0475a_74 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三十条（节选）　复议机关逾期不作决定的，赔偿请求人可以自期限届满之日起三十日内向有管辖权的人民法院赔偿委员会申请作出赔偿决定。
条件与规范方向核对
-/
def check_c9128369c006_30 : Rule :=
  ⟨"复议机关逾期不作决定", .condition, "赔偿请求人", .option, "自期限届满之日起三十日内向有管辖权的人民法院赔偿委员会申请作出赔偿决定"⟩
theorem rule_c9128369c006_30 (e : Evidence) :
    (review check_c9128369c006_30 e = .missing ∨ review check_c9128369c006_30 e = .prohibited) ↔
    conflict check_c9128369c006_30 e := conflict_iff check_c9128369c006_30 e
example : tests check_c9128369c006_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
