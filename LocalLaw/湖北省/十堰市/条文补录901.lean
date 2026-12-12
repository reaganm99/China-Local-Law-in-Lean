import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第十二条（节选）　任何单位和个人有权对侵占、破坏山体的行为进行检举和控告。
主体权利行使
-/
def check_7adbee12c46d_12 : Rule := ⟨.right, none, some "任何单位和个人", "对侵占、破坏山体的行为进行检举和控告"⟩
theorem rule_7adbee12c46d_12 (x : Request) :
    basis check_7adbee12c46d_12 x = .entitled ↔ established check_7adbee12c46d_12 x :=
  basis_iff check_7adbee12c46d_12 x
example : tests check_7adbee12c46d_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第七条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定地方性法规的建议和意见。
主体许可行为
-/
def check_e85621a53e60_7 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定地方性法规的建议和意见"⟩
theorem rule_e85621a53e60_7 (x : Request) :
    basis check_e85621a53e60_7 x = .allowed ↔ established check_e85621a53e60_7 x :=
  basis_iff check_e85621a53e60_7 x
example : tests check_e85621a53e60_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第二十八条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_e85621a53e60_28 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_e85621a53e60_28 (x : Request) :
    basis check_e85621a53e60_28 x = .allowed ↔ established check_e85621a53e60_28 x :=
  basis_iff check_e85621a53e60_28 x
example : tests check_e85621a53e60_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第四十四条（节选）　市人民政府、市中级人民法院、市人民检察院、专门委员会以及下级人民代表大会常务委员会可以向常务委员会提出法规解释要求。
主体许可行为
-/
def check_e85621a53e60_44 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、专门委员会以及下级人民代表大会常务委员会", "向常务委员会提出法规解释要求"⟩
theorem rule_e85621a53e60_44 (x : Request) :
    basis check_e85621a53e60_44 x = .allowed ↔ established check_e85621a53e60_44 x :=
  basis_iff check_e85621a53e60_44 x
example : tests check_e85621a53e60_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第三十六条（节选）　业主不支付的，物业服务人可以催告其在合理期限内支付；
条件许可行为
-/
def check_2c1429b4073b_36 : Rule := ⟨.may, some "业主不支付的", some "物业服务人", "催告其在合理期限内支付"⟩
theorem rule_2c1429b4073b_36 (x : Request) :
    basis check_2c1429b4073b_36 x = .allowed ↔ established check_2c1429b4073b_36 x :=
  basis_iff check_2c1429b4073b_36 x
example : tests check_2c1429b4073b_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第二十九条（节选）　负有农业面源污染防治监督管理职责的主管部门有权对造成农业面源污染的生产经营者进行现场检查。
主体权利行使
-/
def check_2fa121d39c19_29 : Rule := ⟨.right, none, some "负有农业面源污染防治监督管理职责的主管部门", "对造成农业面源污染的生产经营者进行现场检查"⟩
theorem rule_2fa121d39c19_29 (x : Request) :
    basis check_2fa121d39c19_29 x = .entitled ↔ established check_2fa121d39c19_29 x :=
  basis_iff check_2fa121d39c19_29 x
example : tests check_2fa121d39c19_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十七条（节选）　拒不配合的，可以通知公安机关予以协助。
条件许可行为
-/
def check_5a029a726531_37 : Rule := ⟨.may, some "拒不配合的", none, "通知公安机关予以协助"⟩
theorem rule_5a029a726531_37 (x : Request) :
    basis check_5a029a726531_37 x = .allowed ↔ established check_5a029a726531_37 x :=
  basis_iff check_5a029a726531_37 x
example : tests check_5a029a726531_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十八条（节选）　公民有权对不文明行为进行劝阻。
主体权利行使
-/
def check_5a029a726531_38 : Rule := ⟨.right, none, some "公民", "对不文明行为进行劝阻"⟩
theorem rule_5a029a726531_38 (x : Request) :
    basis check_5a029a726531_38 x = .entitled ↔ established check_5a029a726531_38 x :=
  basis_iff check_5a029a726531_38 x
example : tests check_5a029a726531_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第十七条（节选）　出现突发事件、气象灾害等紧急情况时，可以临时关闭参观游览场所。
条件许可行为
-/
def check_9e6c0abf6ecb_17 : Rule := ⟨.may, some "出现突发事件、气象灾害等紧急情况时", none, "临时关闭参观游览场所"⟩
theorem rule_9e6c0abf6ecb_17 (x : Request) :
    basis check_9e6c0abf6ecb_17 x = .allowed ↔ established check_9e6c0abf6ecb_17 x :=
  basis_iff check_9e6c0abf6ecb_17 x
example : tests check_9e6c0abf6ecb_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
