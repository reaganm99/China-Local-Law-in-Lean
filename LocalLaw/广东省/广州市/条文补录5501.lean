import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第三十八条（节选）　家庭成员违反本规定第二十条规定侵害农村女性家庭成员土地承包权和宅基地使用权的，受侵害的女性家庭成员可以依法向人民法院提起诉讼。
依法许可事项核对
-/
def check_9b8b8c0ce158_38 : Rule := ⟨"家庭成员违反本规定第二十条规定侵害农村女性家庭成员土地承包权和宅基地使用权的，", "受侵害的女性家庭成员", .permission, "向人民法院提起诉讼"⟩
theorem rule_9b8b8c0ce158_38 (e : Evidence) :
    review check_9b8b8c0ce158_38 e = .confirmed ↔ verified check_9b8b8c0ce158_38 e :=
  verified_iff check_9b8b8c0ce158_38 e
example : tests check_9b8b8c0ce158_38 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第三十九条（节选）　巡游出租汽车经营者和驾驶员在政府指令性任务中做出突出贡献，拾金不昧、见义勇为、救死扶伤等事迹突出或者维护公共利益、社会稳定、参与社会公益活动事迹突出的，由交通行政主管部门和有关部门依法予以表彰、奖励。
依法办理主体核对
-/
def check_78c65d315673_39 : Rule := ⟨"巡游出租汽车经营者和驾驶员在政府指令性任务中做出突出贡献，拾金不昧、见义勇为、救死扶伤等事迹突出或者维护公共利益、社会稳定、参与社会公益活动事迹突出的，", "交通行政主管部门和有关部门", .assigned, "予以表彰、奖励"⟩
theorem rule_78c65d315673_39 (e : Evidence) :
    review check_78c65d315673_39 e = .confirmed ↔ verified check_78c65d315673_39 e :=
  verified_iff check_78c65d315673_39 e
example : tests check_78c65d315673_39 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第四十四条（节选）　鼓励和支持排污单位投保环境污染责任保险，重点区域、重点行业的排污单位应当依法投保强制性环境污染责任保险。
依法履行事项核对
-/
def check_369481497de3_44 : Rule := ⟨"鼓励和支持排污单位投保环境污染责任保险，", "重点区域、重点行业的排污单位", .duty, "投保强制性环境污染责任保险"⟩
theorem rule_369481497de3_44 (e : Evidence) :
    review check_369481497de3_44 e = .confirmed ↔ verified check_369481497de3_44 e :=
  verified_iff check_369481497de3_44 e
example : tests check_369481497de3_44 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
