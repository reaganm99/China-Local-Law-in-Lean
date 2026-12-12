import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第四十一条（节选）　地方性法规草案起草和审议修改过程中，主任会议、有关专门委员会和常务委员会工作机构可以根据实际情况适时组织开展立法调研。
条件许可行为
-/
def check_5754e60f6ea6_41 : Rule := ⟨.may, some "地方性法规草案起草和审议修改过程中", some "主任会议、有关专门委员会和常务委员会工作机构", "根据实际情况适时组织开展立法调研"⟩
theorem rule_5754e60f6ea6_41 (x : Request) :
    basis check_5754e60f6ea6_41 x = .allowed ↔ established check_5754e60f6ea6_41 x :=
  basis_iff check_5754e60f6ea6_41 x
example : tests check_5754e60f6ea6_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第四十八条（节选）　有关专门委员会、常务委员会法制工作委员会可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_5754e60f6ea6_48 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会法制工作委员会", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_5754e60f6ea6_48 (x : Request) :
    basis check_5754e60f6ea6_48 x = .allowed ↔ established check_5754e60f6ea6_48 x :=
  basis_iff check_5754e60f6ea6_48 x
example : tests check_5754e60f6ea6_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第七条（节选）　任何单位和个人有权检举或者劝阻农村村民住房建设中的违法行为。
主体权利行使
-/
def check_b4cd5f3e43f3_7 : Rule := ⟨.right, none, some "任何单位和个人", "检举或者劝阻农村村民住房建设中的违法行为"⟩
theorem rule_b4cd5f3e43f3_7 (x : Request) :
    basis check_b4cd5f3e43f3_7 x = .entitled ↔ established check_b4cd5f3e43f3_7 x :=
  basis_iff check_b4cd5f3e43f3_7 x
example : tests check_b4cd5f3e43f3_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第十九条（节选）　任何单位和个人可以通过电话、网络等方式举报大气环境违法行为。
主体许可行为
-/
def check_cb3c27fdc79d_19 : Rule := ⟨.may, none, some "任何单位和个人", "通过电话、网络等方式举报大气环境违法行为"⟩
theorem rule_cb3c27fdc79d_19 (x : Request) :
    basis check_cb3c27fdc79d_19 x = .allowed ↔ established check_cb3c27fdc79d_19 x :=
  basis_iff check_cb3c27fdc79d_19 x
example : tests check_cb3c27fdc79d_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第二十三条（节选）　完成社会服务的，可以从轻或者减轻行政处罚。
条件许可行为
-/
def check_4abf8979d4ce_23 : Rule := ⟨.may, some "完成社会服务的", none, "从轻或者减轻行政处罚"⟩
theorem rule_4abf8979d4ce_23 (x : Request) :
    basis check_4abf8979d4ce_23 x = .allowed ↔ established check_4abf8979d4ce_23 x :=
  basis_iff check_4abf8979d4ce_23 x
example : tests check_4abf8979d4ce_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第四条（节选）　县（市、区）人民政府可以因地制宜确定农村生活垃圾管理方式。
主体许可行为
-/
def check_b9067eec8956_4 : Rule := ⟨.may, none, some "县（市、区）人民政府", "因地制宜确定农村生活垃圾管理方式"⟩
theorem rule_b9067eec8956_4 (x : Request) :
    basis check_b9067eec8956_4 x = .allowed ↔ established check_b9067eec8956_4 x :=
  basis_iff check_b9067eec8956_4 x
example : tests check_b9067eec8956_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第二十三条（节选）　生活垃圾焚烧发电厂不能正常运行时，可以通过符合国家标准的方式处理。
条件许可行为
-/
def check_b9067eec8956_23 : Rule := ⟨.may, some "生活垃圾焚烧发电厂不能正常运行时", none, "通过符合国家标准的方式处理"⟩
theorem rule_b9067eec8956_23 (x : Request) :
    basis check_b9067eec8956_23 x = .allowed ↔ established check_b9067eec8956_23 x :=
  basis_iff check_b9067eec8956_23 x
example : tests check_b9067eec8956_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
