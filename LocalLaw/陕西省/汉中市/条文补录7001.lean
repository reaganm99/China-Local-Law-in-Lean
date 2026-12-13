import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第二十五条（节选）　本条例施行前，在重点管理区饲养超过限养数量犬只，自本条例施行之日起六十日内办理犬只免疫和养犬登记的，可以继续饲养。
条件与规范方向核对
-/
def check_433b3eab09f7_25 : Rule :=
  ⟨"本条例施行前，在重点管理区饲养超过限养数量犬只，自本条例施行之日起六十日内办理犬只免疫和养犬登记", .condition, "", .option, "继续饲养"⟩
theorem rule_433b3eab09f7_25 (e : Evidence) :
    (review check_433b3eab09f7_25 e = .missing ∨ review check_433b3eab09f7_25 e = .prohibited) ↔
    conflict check_433b3eab09f7_25 e := conflict_iff check_433b3eab09f7_25 e
example : tests check_433b3eab09f7_25 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第三十五条（节选）　住宅小区及周边区域停车场安装有车牌识别门禁或者道闸识别系统的，物业服务企业和停车场经营者应当采取有效措施，控制语音设备音量，防止超过噪声排放标准排放社会生活噪声。
条件与规范方向核对
-/
def check_81c89f070323_35 : Rule :=
  ⟨"住宅小区及周边区域停车场安装有车牌识别门禁或者道闸识别系统", .condition, "物业服务企业和停车场经营者", .duty, "采取有效措施，控制语音设备音量，防止超过噪声排放标准排放社会生活噪声"⟩
theorem rule_81c89f070323_35 (e : Evidence) :
    (review check_81c89f070323_35 e = .missing ∨ review check_81c89f070323_35 e = .prohibited) ↔
    conflict check_81c89f070323_35 e := conflict_iff check_81c89f070323_35 e
example : tests check_81c89f070323_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
