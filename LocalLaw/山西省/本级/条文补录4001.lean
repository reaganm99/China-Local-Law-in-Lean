import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第四条（节选）　任何单位和个人都有保护引黄工程的义务，对损害引黄工程设施和危及工程安全的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_8e94426cd2ad_4 : Rule := ⟨.unit, "任何单位和个人都有保护引黄工程的义务，对损害引黄工程设施和危及工程安全的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_8e94426cd2ad_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_8e94426cd2ad_4 e h a = .listed ↔ covered check_8e94426cd2ad_4 e h a :=
  covered_iff check_8e94426cd2ad_4 e h a
example : tests check_8e94426cd2ad_4 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第六条（节选）　任何单位和个人对破坏、侵占森林公园内森林风景资源的行为有权进行监督、制止和举报。
单位及个人监督权核对
-/
def check_11f5a6be7026_6 : Rule := ⟨.unit, "任何单位和个人对破坏、侵占森林公园内森林风景资源的行为", "进行监督、制止和举报",
    .oversee, [.stop, .report], none⟩
theorem rule_11f5a6be7026_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_11f5a6be7026_6 e h a = .listed ↔ covered check_11f5a6be7026_6 e h a :=
  covered_iff check_11f5a6be7026_6 e h a
example : tests check_11f5a6be7026_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第五条（节选）　任何单位和个人都有保护水工程和节约用水的责任，对破坏水工程和浪费水、污染水的行为，有权制止和举报。
单位及个人监督权核对
-/
def check_3de1d05ccfc0_5 : Rule := ⟨.unit, "任何单位和个人都有保护水工程和节约用水的责任，对破坏水工程和浪费水、污染水的行为，", "制止和举报",
    .stop, [.report], none⟩
theorem rule_3de1d05ccfc0_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_3de1d05ccfc0_5 e h a = .listed ↔ covered check_3de1d05ccfc0_5 e h a :=
  covered_iff check_3de1d05ccfc0_5 e h a
example : tests check_3de1d05ccfc0_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第四条（节选）　任何单位和个人都有责任保护汾河流域的水环境，并有权对污染汾河流域水环境的行为进行监督、检举和控告。
单位及个人监督权核对
-/
def check_65a5093646bd_4 : Rule := ⟨.unit, "任何单位和个人都有责任保护汾河流域的水环境，并", "对污染汾河流域水环境的行为进行监督、检举和控告",
    .oversee, [.denounce, .accuse], none⟩
theorem rule_65a5093646bd_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_65a5093646bd_4 e h a = .listed ↔ covered check_65a5093646bd_4 e h a :=
  covered_iff check_65a5093646bd_4 e h a
example : tests check_65a5093646bd_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第二十七条（节选）　任何组织或者个人对辅警的违法、违纪行为，有权进行检举和控告。
组织及个人监督权核对
-/
def check_ffd170fc038b_27 : Rule := ⟨.organization, "任何组织或者个人对辅警的违法、违纪行为，", "进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_ffd170fc038b_27 (e : Evidence) (h : Holder) (a : Act) :
    review check_ffd170fc038b_27 e h a = .listed ↔ covered check_ffd170fc038b_27 e h a :=
  covered_iff check_ffd170fc038b_27 e h a
example : tests check_ffd170fc038b_27 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第六条（节选）　任何单位和个人都有保护邮政设施，维护邮政通信安全和畅通的义务，有权制止、举报破坏邮政设施、危害邮政通信安全的行为。
单位及个人监督权核对
-/
def check_0a109722ec7b_6 : Rule := ⟨.unit, "任何单位和个人都有保护邮政设施，维护邮政通信安全和畅通的义务，", "制止、举报破坏邮政设施、危害邮政通信安全的行为",
    .stop, [.report], none⟩
theorem rule_0a109722ec7b_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_0a109722ec7b_6 e h a = .listed ↔ covered check_0a109722ec7b_6 e h a :=
  covered_iff check_0a109722ec7b_6 e h a
example : tests check_0a109722ec7b_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
