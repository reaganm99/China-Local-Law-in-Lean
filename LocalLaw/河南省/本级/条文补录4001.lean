import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第七条（节选）　任何单位和个人都有保护南湾水库饮用水水源的义务，有权制止和检举污染和破坏南湾水库饮用水水源的行为。
单位及个人监督权核对
-/
def check_396681e8ad0c_7 : Rule := ⟨.unit, "任何单位和个人都有保护南湾水库饮用水水源的义务，", "制止和检举污染和破坏南湾水库饮用水水源的行为",
    .stop, [.denounce], none⟩
theorem rule_396681e8ad0c_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_396681e8ad0c_7 e h a = .listed ↔ covered check_396681e8ad0c_7 e h a :=
  covered_iff check_396681e8ad0c_7 e h a
example : tests check_396681e8ad0c_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第九条（节选）　任何组织或者个人对违反本条例的行为，有权向文化主管部门或者其他相关部门投诉或者举报。
组织及个人监督权核对
-/
def check_b66457cdcfc8_9 : Rule := ⟨.organization, "任何组织或者个人对违反本条例的行为，", "向文化主管部门或者其他相关部门投诉或者举报",
    .complain, [.report], some "文化主管部门或者其他相关部门"⟩
theorem rule_b66457cdcfc8_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_b66457cdcfc8_9 e h a = .listed ↔ covered check_b66457cdcfc8_9 e h a :=
  covered_iff check_b66457cdcfc8_9 e h a
example : tests check_b66457cdcfc8_9 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第七条（节选）　任何单位和个人都有爱护农村公路、公路用地及公路附属设施的义务，对破坏、损坏或者非法占用农村公路、公路用地、公路附属设施以及其他影响农村公路安全的违法行为，有权制止、举报和控告。
单位及个人监督权核对
-/
def check_9104310cc12f_7 : Rule := ⟨.unit, "任何单位和个人都有爱护农村公路、公路用地及公路附属设施的义务，对破坏、损坏或者非法占用农村公路、公路用地、公路附属设施以及其他影响农村公路安全的违法行为，", "制止、举报和控告",
    .stop, [.report, .accuse], none⟩
theorem rule_9104310cc12f_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_9104310cc12f_7 e h a = .listed ↔ covered check_9104310cc12f_7 e h a :=
  covered_iff check_9104310cc12f_7 e h a
example : tests check_9104310cc12f_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第八条（节选）　任何单位和个人都有保护历史文化名城的义务，有权劝阻、制止、检举破坏历史文化名城的行为。
单位及个人监督权核对
-/
def check_053fc9e6f8cb_8 : Rule := ⟨.unit, "任何单位和个人都有保护历史文化名城的义务，", "劝阻、制止、检举破坏历史文化名城的行为",
    .dissuade, [.stop, .denounce], none⟩
theorem rule_053fc9e6f8cb_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_053fc9e6f8cb_8 e h a = .listed ↔ covered check_053fc9e6f8cb_8 e h a :=
  covered_iff check_053fc9e6f8cb_8 e h a
example : tests check_053fc9e6f8cb_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第五条（节选）　任何单位和个人都有保护地质环境的义务，并有权对破坏地质环境的行为进行检举和控告。
单位及个人监督权核对
-/
def check_c9dd69faef50_5 : Rule := ⟨.unit, "任何单位和个人都有保护地质环境的义务，并", "对破坏地质环境的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_c9dd69faef50_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_c9dd69faef50_5 e h a = .listed ↔ covered check_c9dd69faef50_5 e h a :=
  covered_iff check_c9dd69faef50_5 e h a
example : tests check_c9dd69faef50_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第七条（节选）　任何单位和个人都有保护基本农田的义务，有权对侵占、破坏基本农田以及其他违反本条例的行为进行检举、控告。
单位及个人监督权核对
-/
def check_f35c2731f1ab_7 : Rule := ⟨.unit, "任何单位和个人都有保护基本农田的义务，", "对侵占、破坏基本农田以及其他违反本条例的行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_f35c2731f1ab_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_f35c2731f1ab_7 e h a = .listed ↔ covered check_f35c2731f1ab_7 e h a :=
  covered_iff check_f35c2731f1ab_7 e h a
example : tests check_f35c2731f1ab_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第八条（节选）　任何单位和个人都有权对破坏水土资源、造成水土流失的行为进行举报。
单位及个人监督权核对
-/
def check_2b68b592b27e_8 : Rule := ⟨.unit, "任何单位和个人都", "对破坏水土资源、造成水土流失的行为进行举报",
    .report, [], none⟩
theorem rule_2b68b592b27e_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_2b68b592b27e_8 e h a = .listed ↔ covered check_2b68b592b27e_8 e h a :=
  covered_iff check_2b68b592b27e_8 e h a
example : tests check_2b68b592b27e_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第九条（节选）　任何单位和个人对侵占、破坏矿产资源及其他违反矿产资源管理法律、法规的行为，有权进行检举、控告。
单位及个人监督权核对
-/
def check_82a48a07c49f_9 : Rule := ⟨.unit, "任何单位和个人对侵占、破坏矿产资源及其他违反矿产资源管理法律、法规的行为，", "进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_82a48a07c49f_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_82a48a07c49f_9 e h a = .listed ↔ covered check_82a48a07c49f_9 e h a :=
  covered_iff check_82a48a07c49f_9 e h a
example : tests check_82a48a07c49f_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第三十三条（节选）　任何组织或者个人对违反本条例的行为，有权向有关部门投诉、举报。
组织及个人监督权核对
-/
def check_adac27b83a11_33 : Rule := ⟨.organization, "任何组织或者个人对违反本条例的行为，", "向有关部门投诉、举报",
    .complain, [.report], some "有关部门"⟩
theorem rule_adac27b83a11_33 (e : Evidence) (h : Holder) (a : Act) :
    review check_adac27b83a11_33 e h a = .listed ↔ covered check_adac27b83a11_33 e h a :=
  covered_iff check_adac27b83a11_33 e h a
example : tests check_adac27b83a11_33 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第九条（节选）　任何单位和个人都有依法保护革命文物的义务，有权对歪曲、丑化、亵渎或者损毁、侵占、破坏革命文物的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_79fafb9e3bc0_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护革命文物的义务，", "对歪曲、丑化、亵渎或者损毁、侵占、破坏革命文物的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_79fafb9e3bc0_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_79fafb9e3bc0_9 e h a = .listed ↔ covered check_79fafb9e3bc0_9 e h a :=
  covered_iff check_79fafb9e3bc0_9 e h a
example : tests check_79fafb9e3bc0_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第八条（节选）　任何单位和个人都有保护黄河工程设施的义务，对破坏黄河工程的行为有权制止、检举和控告。
单位及个人监督权核对
-/
def check_c05832e41427_8 : Rule := ⟨.unit, "任何单位和个人都有保护黄河工程设施的义务，对破坏黄河工程的行为", "制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_c05832e41427_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_c05832e41427_8 e h a = .listed ↔ covered check_c05832e41427_8 e h a :=
  covered_iff check_c05832e41427_8 e h a
example : tests check_c05832e41427_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
