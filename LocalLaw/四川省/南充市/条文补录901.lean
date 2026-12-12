import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第七十五条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构可以组织对实施满三年的地方性法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_d463517bf8b4_75 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作机构", "组织对实施满三年的地方性法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_d463517bf8b4_75 (x : Request) :
    basis check_d463517bf8b4_75 x = .allowed ↔ established check_d463517bf8b4_75 x :=
  basis_iff check_d463517bf8b4_75 x
example : tests check_d463517bf8b4_75 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第七十七条（节选）　市人民代表大会常务委员会可以与高等院校、科研院所等建立立法协作基地。
主体许可行为
-/
def check_d463517bf8b4_77 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", "与高等院校、科研院所等建立立法协作基地"⟩
theorem rule_d463517bf8b4_77 (x : Request) :
    basis check_d463517bf8b4_77 x = .allowed ↔ established check_d463517bf8b4_77 x :=
  basis_iff check_d463517bf8b4_77 x
example : tests check_d463517bf8b4_77 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十二条（节选）　市、县（市、区）人民政府可以利用闲置的公共场所或者国有闲置房屋将其改造为传统地方戏剧活动场所。
主体许可行为
-/
def check_4b4f180cab7f_22 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "利用闲置的公共场所或者国有闲置房屋将其改造为传统地方戏剧活动场所"⟩
theorem rule_4b4f180cab7f_22 (x : Request) :
    basis check_4b4f180cab7f_22 x = .allowed ↔ established check_4b4f180cab7f_22 x :=
  basis_iff check_4b4f180cab7f_22 x
example : tests check_4b4f180cab7f_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第五十条（节选）　市、市辖区人民政府可以对历史建筑的维护和修缮给予补助。
主体许可行为
-/
def check_cff42ec3936d_50 : Rule := ⟨.may, none, some "市、市辖区人民政府", "对历史建筑的维护和修缮给予补助"⟩
theorem rule_cff42ec3936d_50 (x : Request) :
    basis check_cff42ec3936d_50 x = .allowed ↔ established check_cff42ec3936d_50 x :=
  basis_iff check_cff42ec3936d_50 x
example : tests check_cff42ec3936d_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第十三条（节选）　遇到转弯或者遇有障碍时，可以临时借用其他车道。
条件许可行为
-/
def check_6e3f3fc1d996_13 : Rule := ⟨.may, some "遇到转弯或者遇有障碍时", none, "临时借用其他车道"⟩
theorem rule_6e3f3fc1d996_13 (x : Request) :
    basis check_6e3f3fc1d996_13 x = .allowed ↔ established check_6e3f3fc1d996_13 x :=
  basis_iff check_6e3f3fc1d996_13 x
example : tests check_6e3f3fc1d996_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第三十三条（节选）　县（市、区）精神文明建设工作机构可以会同有关部门、新闻媒体对社会反响强烈、群众反映集中的不文明行为依法予以曝光。
主体许可行为
-/
def check_8d200477b451_33 : Rule := ⟨.may, none, some "县（市、区）精神文明建设工作机构", "会同有关部门、新闻媒体对社会反响强烈、群众反映集中的不文明行为依法予以曝光"⟩
theorem rule_8d200477b451_33 (x : Request) :
    basis check_8d200477b451_33 x = .allowed ↔ established check_8d200477b451_33 x :=
  basis_iff check_8d200477b451_33 x
example : tests check_8d200477b451_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第三十九条（节选）　任何单位和个人有权对违反生活垃圾管理法律、法规的行为进行劝阻、制止、投诉和举报。
主体权利行使
-/
def check_5c8363c90964_39 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾管理法律、法规的行为进行劝阻、制止、投诉和举报"⟩
theorem rule_5c8363c90964_39 (x : Request) :
    basis check_5c8363c90964_39 x = .entitled ↔ established check_5c8363c90964_39 x :=
  basis_iff check_5c8363c90964_39 x
example : tests check_5c8363c90964_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
