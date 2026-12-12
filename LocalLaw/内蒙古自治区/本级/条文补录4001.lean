import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第十条（节选）　任何单位和个人都有保护元上都遗址的义务，并有权对破坏元上都遗址及保护设施的违法行为进行检举和控告。
单位及个人监督权核对
-/
def check_853764cc5acd_10 : Rule := ⟨.unit, "任何单位和个人都有保护元上都遗址的义务，并", "对破坏元上都遗址及保护设施的违法行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_853764cc5acd_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_853764cc5acd_10 e h a = .listed ↔ covered check_853764cc5acd_10 e h a :=
  covered_iff check_853764cc5acd_10 e h a
example : tests check_853764cc5acd_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第八条（节选）　任何单位和个人都有保护农村牧区饮用水水源和供水设施的义务，有权制止、检举和控告破坏或者损坏饮用水水源和供水设施的违法行为。
单位及个人监督权核对
-/
def check_0448ab8b6778_8 : Rule := ⟨.unit, "任何单位和个人都有保护农村牧区饮用水水源和供水设施的义务，", "制止、检举和控告破坏或者损坏饮用水水源和供水设施的违法行为",
    .stop, [.denounce, .accuse], none⟩
theorem rule_0448ab8b6778_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_0448ab8b6778_8 e h a = .listed ↔ covered check_0448ab8b6778_8 e h a :=
  covered_iff check_0448ab8b6778_8 e h a
example : tests check_0448ab8b6778_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第九条（节选）　任何单位和个人都有保护保护区自然环境和自然资源的义务，并有权对破坏、侵占自然环境、自然资源的行为进行举报。
单位及个人监督权核对
-/
def check_67ce7b90eb86_9 : Rule := ⟨.unit, "任何单位和个人都有保护保护区自然环境和自然资源的义务，并", "对破坏、侵占自然环境、自然资源的行为进行举报",
    .report, [], none⟩
theorem rule_67ce7b90eb86_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_67ce7b90eb86_9 e h a = .listed ↔ covered check_67ce7b90eb86_9 e h a :=
  covered_iff check_67ce7b90eb86_9 e h a
example : tests check_67ce7b90eb86_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第九条（节选）　任何单位和个人有权对违反本条例规定的行为、非法金融活动以及已经形成重大金融风险或者可能引发重大金融风险的地方金融活动进行投诉、举报。
单位及个人监督权核对
-/
def check_a9879d8c88d0_9 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例规定的行为、非法金融活动以及已经形成重大金融风险或者可能引发重大金融风险的地方金融活动进行投诉、举报",
    .complain, [.report], none⟩
theorem rule_a9879d8c88d0_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_a9879d8c88d0_9 e h a = .listed ↔ covered check_a9879d8c88d0_9 e h a :=
  covered_iff check_a9879d8c88d0_9 e h a
example : tests check_a9879d8c88d0_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第六条（节选）　任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并有权制止和检举破坏防洪工程设施的行为。
单位及个人监督权核对
-/
def check_0f110ce352aa_6 : Rule := ⟨.unit, "任何单位和个人都有保护防洪工程设施和依法参加防汛抗洪的义务，并", "制止和检举破坏防洪工程设施的行为",
    .stop, [.denounce], none⟩
theorem rule_0f110ce352aa_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_0f110ce352aa_6 e h a = .listed ↔ covered check_0f110ce352aa_6 e h a :=
  covered_iff check_0f110ce352aa_6 e h a
example : tests check_0f110ce352aa_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第八条（节选）　任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并有权对破坏水土资源、造成水土流失的行为进行举报。
单位及个人监督权核对
-/
def check_5119914f213f_8 : Rule := ⟨.unit, "任何单位和个人都有保护水土资源、预防和治理水土流失的义务，并", "对破坏水土资源、造成水土流失的行为进行举报",
    .report, [], none⟩
theorem rule_5119914f213f_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_5119914f213f_8 e h a = .listed ↔ covered check_5119914f213f_8 e h a :=
  covered_iff check_5119914f213f_8 e h a
example : tests check_5119914f213f_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第五条（节选）　任何单位和个人都有保护水工程的义务，对破坏水工程的行为，有权制止和举报。
单位及个人监督权核对
-/
def check_8611bd47808c_5 : Rule := ⟨.unit, "任何单位和个人都有保护水工程的义务，对破坏水工程的行为，", "制止和举报",
    .stop, [.report], none⟩
theorem rule_8611bd47808c_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_8611bd47808c_5 e h a = .listed ↔ covered check_8611bd47808c_5 e h a :=
  covered_iff check_8611bd47808c_5 e h a
example : tests check_8611bd47808c_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第三十五条（节选）　任何组织和个人对妨害爱国卫生的行为有权投诉、举报。
组织及个人监督权核对
-/
def check_4cac192cc90b_35 : Rule := ⟨.organization, "任何组织和个人对妨害爱国卫生的行为", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_4cac192cc90b_35 (e : Evidence) (h : Holder) (a : Act) :
    review check_4cac192cc90b_35 e h a = .listed ↔ covered check_4cac192cc90b_35 e h a :=
  covered_iff check_4cac192cc90b_35 e h a
example : tests check_4cac192cc90b_35 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第二十条（节选）　任何组织和个人都有保护草原的义务，有权制止、举报在草畜平衡区超载放牧和在禁牧区、休牧期放牧的行为。
组织及个人监督权核对
-/
def check_f8399a4da9b8_20 : Rule := ⟨.organization, "任何组织和个人都有保护草原的义务，", "制止、举报在草畜平衡区超载放牧和在禁牧区、休牧期放牧的行为",
    .stop, [.report], none⟩
theorem rule_f8399a4da9b8_20 (e : Evidence) (h : Holder) (a : Act) :
    review check_f8399a4da9b8_20 e h a = .listed ↔ covered check_f8399a4da9b8_20 e h a :=
  covered_iff check_f8399a4da9b8_20 e h a
example : tests check_f8399a4da9b8_20 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第四条（节选）　任何单位和个人对计量违法行为有权检举和控告。
单位及个人监督权核对
-/
def check_67c8054eef66_4 : Rule := ⟨.unit, "任何单位和个人对计量违法行为", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_67c8054eef66_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_67c8054eef66_4 e h a = .listed ↔ covered check_67c8054eef66_4 e h a :=
  covered_iff check_67c8054eef66_4 e h a
example : tests check_67c8054eef66_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第十条（节选）　任何单位和个人对违反本条例的行为，有权进行举报或者投诉。
单位及个人监督权核对
-/
def check_6aff1fe5dfaf_10 : Rule := ⟨.unit, "任何单位和个人对违反本条例的行为，", "进行举报或者投诉",
    .report, [.complain], none⟩
theorem rule_6aff1fe5dfaf_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_6aff1fe5dfaf_10 e h a = .listed ↔ covered check_6aff1fe5dfaf_10 e h a :=
  covered_iff check_6aff1fe5dfaf_10 e h a
example : tests check_6aff1fe5dfaf_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第十三条（节选）　任何组织和个人都有依法保护革命文物的义务，有权对损毁、破坏、侵占、丑化、歪曲、亵渎革命文物等行为进行劝阻、投诉、举报。
组织及个人监督权核对
-/
def check_2076cf565ee9_13 : Rule := ⟨.organization, "任何组织和个人都有依法保护革命文物的义务，", "对损毁、破坏、侵占、丑化、歪曲、亵渎革命文物等行为进行劝阻、投诉、举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_2076cf565ee9_13 (e : Evidence) (h : Holder) (a : Act) :
    review check_2076cf565ee9_13 e h a = .listed ↔ covered check_2076cf565ee9_13 e h a :=
  covered_iff check_2076cf565ee9_13 e h a
example : tests check_2076cf565ee9_13 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第九条（节选）　任何单位和个人都有义务保护饮用水水源，有权举报污染和破坏饮用水水源的行为。
单位及个人监督权核对
-/
def check_c8d78feeb680_9 : Rule := ⟨.unit, "任何单位和个人都有义务保护饮用水水源，", "举报污染和破坏饮用水水源的行为",
    .report, [], none⟩
theorem rule_c8d78feeb680_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_c8d78feeb680_9 e h a = .listed ↔ covered check_c8d78feeb680_9 e h a :=
  covered_iff check_c8d78feeb680_9 e h a
example : tests check_c8d78feeb680_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
