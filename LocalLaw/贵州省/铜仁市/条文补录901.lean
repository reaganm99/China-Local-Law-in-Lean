import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第七条（节选）　任何组织和个人有权依法举报或者劝阻破坏铜仁古城的行为。
主体权利行使
-/
def check_4e55d11009e5_7 : Rule := ⟨.right, none, some "任何组织和个人", "依法举报或者劝阻破坏铜仁古城的行为"⟩
theorem rule_4e55d11009e5_7 (x : Request) :
    basis check_4e55d11009e5_7 x = .entitled ↔ established check_4e55d11009e5_7 x :=
  basis_iff check_4e55d11009e5_7 x
example : tests check_4e55d11009e5_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第六条（节选）　任何组织和个人有权对违反山体保护的行为进行投诉或者举报。
主体权利行使
-/
def check_aa4f062b9e25_6 : Rule := ⟨.right, none, some "任何组织和个人", "对违反山体保护的行为进行投诉或者举报"⟩
theorem rule_aa4f062b9e25_6 (x : Request) :
    basis check_aa4f062b9e25_6 x = .entitled ↔ established check_aa4f062b9e25_6 x :=
  basis_iff check_aa4f062b9e25_6 x
example : tests check_aa4f062b9e25_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第二十二条（节选）　市、区人民政府及相关主管部门可以在适合开放的山体内规划建设城市山体公园。
主体许可行为
-/
def check_aa4f062b9e25_22 : Rule := ⟨.may, none, some "市、区人民政府及相关主管部门", "在适合开放的山体内规划建设城市山体公园"⟩
theorem rule_aa4f062b9e25_22 (x : Request) :
    basis check_aa4f062b9e25_22 x = .allowed ↔ established check_aa4f062b9e25_22 x :=
  basis_iff check_aa4f062b9e25_22 x
example : tests check_aa4f062b9e25_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第二十三条（节选）　市、区人民政府及相关主管部门可以在具有水土保持、水源涵养等生态功能的山体内规划建设城市生态公园。
主体许可行为
-/
def check_aa4f062b9e25_23 : Rule := ⟨.may, none, some "市、区人民政府及相关主管部门", "在具有水土保持、水源涵养等生态功能的山体内规划建设城市生态公园"⟩
theorem rule_aa4f062b9e25_23 (x : Request) :
    basis check_aa4f062b9e25_23 x = .allowed ↔ established check_aa4f062b9e25_23 x :=
  basis_iff check_aa4f062b9e25_23 x
example : tests check_aa4f062b9e25_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第十四条（节选）　传统村落内村（居）民房屋因保护需要不能进行改建、扩建的，可以在预留的住宅建设用地内依法申请宅基地。
条件许可行为
-/
def check_04718a3f0212_14 : Rule := ⟨.may, some "传统村落内村（居）民房屋因保护需要不能进行改建、扩建的", none, "在预留的住宅建设用地内依法申请宅基地"⟩
theorem rule_04718a3f0212_14 (x : Request) :
    basis check_04718a3f0212_14 x = .allowed ↔ established check_04718a3f0212_14 x :=
  basis_iff check_04718a3f0212_14 x
example : tests check_04718a3f0212_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第十条（节选）　业主可以通过选聘物业服务人、自行管理等方式实施物业管理。
主体许可行为
-/
def check_adebd5adb14a_10 : Rule := ⟨.may, none, some "业主", "通过选聘物业服务人、自行管理等方式实施物业管理"⟩
theorem rule_adebd5adb14a_10 (x : Request) :
    basis check_adebd5adb14a_10 x = .allowed ↔ established check_adebd5adb14a_10 x :=
  basis_iff check_adebd5adb14a_10 x
example : tests check_adebd5adb14a_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第六条（节选）　任何单位和个人有权劝阻或者举报污染农村饮用水水源地、破坏供水设施的行为。
主体权利行使
-/
def check_d65ba0f938fb_6 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻或者举报污染农村饮用水水源地、破坏供水设施的行为"⟩
theorem rule_d65ba0f938fb_6 (x : Request) :
    basis check_d65ba0f938fb_6 x = .entitled ↔ established check_d65ba0f938fb_6 x :=
  basis_iff check_d65ba0f938fb_6 x
example : tests check_d65ba0f938fb_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第八条（节选）　国家机关、社会团体、企业事业组织、公民可以向常务委员会书面提出制定地方性法规的建议。
主体许可行为
-/
def check_dfa8fd5d6c45_8 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织、公民", "向常务委员会书面提出制定地方性法规的建议"⟩
theorem rule_dfa8fd5d6c45_8 (x : Request) :
    basis check_dfa8fd5d6c45_8 x = .allowed ↔ established check_dfa8fd5d6c45_8 x :=
  basis_iff check_dfa8fd5d6c45_8 x
example : tests check_dfa8fd5d6c45_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第三十二条（节选）　常务委员会会议审议法规案时，可以采取分组会议、联组会议、全体会议的形式进行。
条件许可行为
-/
def check_dfa8fd5d6c45_32 : Rule := ⟨.may, some "常务委员会会议审议法规案时", none, "采取分组会议、联组会议、全体会议的形式进行"⟩
theorem rule_dfa8fd5d6c45_32 (x : Request) :
    basis check_dfa8fd5d6c45_32 x = .allowed ↔ established check_dfa8fd5d6c45_32 x :=
  basis_iff check_dfa8fd5d6c45_32 x
example : tests check_dfa8fd5d6c45_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第五十八条（节选）　常务委员会可以与相关设区的市、自治州人民代表大会常务委员会建立区域协同立法工作机制。
主体许可行为
-/
def check_dfa8fd5d6c45_58 : Rule := ⟨.may, none, some "常务委员会", "与相关设区的市、自治州人民代表大会常务委员会建立区域协同立法工作机制"⟩
theorem rule_dfa8fd5d6c45_58 (x : Request) :
    basis check_dfa8fd5d6c45_58 x = .allowed ↔ established check_dfa8fd5d6c45_58 x :=
  basis_iff check_dfa8fd5d6c45_58 x
example : tests check_dfa8fd5d6c45_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第九条（节选）　单位和个人有权依法举报或者劝阻污染环境和破坏资源的行为。
主体权利行使
-/
def check_8ecb6571db9f_9 : Rule := ⟨.right, none, some "单位和个人", "依法举报或者劝阻污染环境和破坏资源的行为"⟩
theorem rule_8ecb6571db9f_9 (x : Request) :
    basis check_8ecb6571db9f_9 x = .entitled ↔ established check_8ecb6571db9f_9 x :=
  basis_iff check_8ecb6571db9f_9 x
example : tests check_8ecb6571db9f_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第八条（节选）　任何单位和个人发现可能属于红色遗址遗迹的，可以向县级人民政府文化主管部门提供有关依据、提出保护建议。
条件许可行为
-/
def check_810167d00c5b_8 : Rule := ⟨.may, some "任何单位和个人发现可能属于红色遗址遗迹的", none, "向县级人民政府文化主管部门提供有关依据、提出保护建议"⟩
theorem rule_810167d00c5b_8 (x : Request) :
    basis check_810167d00c5b_8 x = .allowed ↔ established check_810167d00c5b_8 x :=
  basis_iff check_810167d00c5b_8 x
example : tests check_810167d00c5b_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第十七条（节选）　集体和个人所有的红色遗址遗迹保护责任人不具备修缮能力的，县级人民政府可以给予帮助或者通过产权置换、购买等方式进行保护。
条件许可行为
-/
def check_810167d00c5b_17 : Rule := ⟨.may, some "集体和个人所有的红色遗址遗迹保护责任人不具备修缮能力的", some "县级人民政府", "给予帮助或者通过产权置换、购买等方式进行保护"⟩
theorem rule_810167d00c5b_17 (x : Request) :
    basis check_810167d00c5b_17 x = .allowed ↔ established check_810167d00c5b_17 x :=
  basis_iff check_810167d00c5b_17 x
example : tests check_810167d00c5b_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第九条（节选）　任何单位和个人有权依法举报或者制止污染、破坏锦江流域生态环境的行为。
主体权利行使
-/
def check_93fc3bbf704f_9 : Rule := ⟨.right, none, some "任何单位和个人", "依法举报或者制止污染、破坏锦江流域生态环境的行为"⟩
theorem rule_93fc3bbf704f_9 (x : Request) :
    basis check_93fc3bbf704f_9 x = .entitled ↔ established check_93fc3bbf704f_9 x :=
  basis_iff check_93fc3bbf704f_9 x
example : tests check_93fc3bbf704f_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第十六条（节选）　同一个代表性项目有两个以上个人或者团体符合代表性传承人认定条件的，可以同时认定为代表性传承人。
条件许可行为
-/
def check_98f66b22d8a6_16 : Rule := ⟨.may, some "同一个代表性项目有两个以上个人或者团体符合代表性传承人认定条件的", none, "同时认定为代表性传承人"⟩
theorem rule_98f66b22d8a6_16 (x : Request) :
    basis check_98f66b22d8a6_16 x = .allowed ↔ established check_98f66b22d8a6_16 x :=
  basis_iff check_98f66b22d8a6_16 x
example : tests check_98f66b22d8a6_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
