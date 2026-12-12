import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第二十一条（节选）　因特殊情况需要闭园的，应当提前向社会公布，并向园林绿化主管部门备案。
并列行为核对
-/
def check_e469d20e0ef2_21 : Rule := ⟨"因特殊情况需要闭园的，", "提前向社会公布", .none, "向园林绿化主管部门备案"⟩
theorem rule_e469d20e0ef2_21 (e : Evidence) :
    review check_e469d20e0ef2_21 e = .met ↔ fulfilled check_e469d20e0ef2_21 e :=
  met_iff check_e469d20e0ef2_21 e
example : tests check_e469d20e0ef2_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第三十三条（节选）　新建的公共厕所应当为水冲式厕所，并符合国家规定的建设标准。
并列行为核对
-/
def check_36b59f62c8a6_33 : Rule := ⟨"新建的公共厕所", "为水冲式厕所", .none, "符合国家规定的建设标准"⟩
theorem rule_36b59f62c8a6_33 (e : Evidence) :
    review check_36b59f62c8a6_33 e = .met ↔ fulfilled check_36b59f62c8a6_33 e :=
  met_iff check_36b59f62c8a6_33 e
example : tests check_36b59f62c8a6_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第三十条（节选）　规划区内建成面积在三千平方米以上，经市、县（市）人民政府确定为永久绿地的，应当报同级人民代表大会常务委员会备案，向社会公布，并在确定的永久绿地设置显著标识予以公示。
并列行为核对
-/
def check_c638dae2c9b7_30 : Rule := ⟨"规划区内建成面积在三千平方米以上，经市、县（市）人民政府确定为永久绿地的，", "报同级人民代表大会常务委员会备案，向社会公布", .none, "在确定的永久绿地设置显著标识予以公示"⟩
theorem rule_c638dae2c9b7_30 (e : Evidence) :
    review check_c638dae2c9b7_30 e = .met ↔ fulfilled check_c638dae2c9b7_30 e :=
  met_iff check_c638dae2c9b7_30 e
example : tests check_c638dae2c9b7_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第十八条（节选）　市、县（市、区）工业和信息化部门应当对本辖区内国家确定的严重污染大气环境的工艺、设备、产品进行登记，限期淘汰，并向社会公布。
并列公开核对
-/
def check_d287388a737c_18 : Rule := ⟨"市、县（市、区）工业和信息化部门", "对本辖区内国家确定的严重污染大气环境的工艺、设备、产品进行登记，限期淘汰", .audience "向社会", "公布"⟩
theorem rule_d287388a737c_18 (e : Evidence) :
    review check_d287388a737c_18 e = .met ↔ fulfilled check_d287388a737c_18 e :=
  met_iff check_d287388a737c_18 e
example : tests check_d287388a737c_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第二十三条（节选）　从事港口经营，应当依法办理港口经营许可，并取得营业执照。
并列行为核对
-/
def check_d8893af754f2_23 : Rule := ⟨"从事港口经营，", "依法办理港口经营许可", .none, "取得营业执照"⟩
theorem rule_d8893af754f2_23 (e : Evidence) :
    review check_d8893af754f2_23 e = .met ↔ fulfilled check_d8893af754f2_23 e :=
  met_iff check_d8893af754f2_23 e
example : tests check_d8893af754f2_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第十三条（节选）　管委会和农高区内企业引进的高层次人才，相关部门应当优先办理有关手续，及时解决住房、就业、户籍、医疗和教育等问题，并在项目申报、科研条件保障等方面提供便利。
并列行为核对
-/
def check_35dabc10bc83_13 : Rule := ⟨"管委会和农高区内企业引进的高层次人才，相关部门", "优先办理有关手续，及时解决住房、就业、户籍、医疗和教育等问题", .none, "在项目申报、科研条件保障等方面提供便利"⟩
theorem rule_35dabc10bc83_13 (e : Evidence) :
    review check_35dabc10bc83_13 e = .met ↔ fulfilled check_35dabc10bc83_13 e :=
  met_iff check_35dabc10bc83_13 e
example : tests check_35dabc10bc83_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
