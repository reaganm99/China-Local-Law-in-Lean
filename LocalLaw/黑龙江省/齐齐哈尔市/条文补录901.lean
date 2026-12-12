import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第十四条（节选）　国家机关、社会组织和企业事业单位以及个人可以提出立法项目建议。
主体许可行为
-/
def check_10332f7df3b4_14 : Rule := ⟨.may, none, some "国家机关、社会组织和企业事业单位以及个人", "提出立法项目建议"⟩
theorem rule_10332f7df3b4_14 (x : Request) :
    basis check_10332f7df3b4_14 x = .allowed ↔ established check_10332f7df3b4_14 x :=
  basis_iff check_10332f7df3b4_14 x
example : tests check_10332f7df3b4_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第二十八条（节选）　市人民政府、各专门委员会可以向常务委员会提出法规案。
主体许可行为
-/
def check_10332f7df3b4_28 : Rule := ⟨.may, none, some "市人民政府、各专门委员会", "向常务委员会提出法规案"⟩
theorem rule_10332f7df3b4_28 (x : Request) :
    basis check_10332f7df3b4_28 x = .allowed ↔ established check_10332f7df3b4_28 x :=
  basis_iff check_10332f7df3b4_28 x
example : tests check_10332f7df3b4_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第三十二条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_e06515dc428c_32 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_e06515dc428c_32 (x : Request) :
    basis check_e06515dc428c_32 x = .allowed ↔ established check_e06515dc428c_32 x :=
  basis_iff check_e06515dc428c_32 x
example : tests check_e06515dc428c_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第二十二条（节选）　城市供水单位或者用户对用水计量器具准确度有异议的，可以向当地计量行政主管部门申请重新检定。
条件许可行为
-/
def check_1245f874bc44_22 : Rule := ⟨.may, some "城市供水单位或者用户对用水计量器具准确度有异议的", none, "向当地计量行政主管部门申请重新检定"⟩
theorem rule_1245f874bc44_22 (x : Request) :
    basis check_1245f874bc44_22 x = .allowed ↔ established check_1245f874bc44_22 x :=
  basis_iff check_1245f874bc44_22 x
example : tests check_1245f874bc44_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第十七条（节选）　因特殊原因需要抢修的，可以边抢修边通知有关单位、人员予以配合。
条件许可行为
-/
def check_a8236ae3b22d_17 : Rule := ⟨.may, some "因特殊原因需要抢修的", none, "边抢修边通知有关单位、人员予以配合"⟩
theorem rule_a8236ae3b22d_17 (x : Request) :
    basis check_a8236ae3b22d_17 x = .allowed ↔ established check_a8236ae3b22d_17 x :=
  basis_iff check_a8236ae3b22d_17 x
example : tests check_a8236ae3b22d_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第三十一条（节选）　投放的生活垃圾不符合分类规定的，分类投放管理责任人可以要求投放主体按照规定进行分拣；
条件许可行为
-/
def check_6677b34f8a8a_31 : Rule := ⟨.may, some "投放的生活垃圾不符合分类规定的", some "分类投放管理责任人", "要求投放主体按照规定进行分拣"⟩
theorem rule_6677b34f8a8a_31 (x : Request) :
    basis check_6677b34f8a8a_31 x = .allowed ↔ established check_6677b34f8a8a_31 x :=
  basis_iff check_6677b34f8a8a_31 x
example : tests check_6677b34f8a8a_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第三十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a63113e4cea6_35 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a63113e4cea6_35 (x : Request) :
    basis check_a63113e4cea6_35 x = .allowed ↔ established check_a63113e4cea6_35 x :=
  basis_iff check_a63113e4cea6_35 x
example : tests check_a63113e4cea6_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
