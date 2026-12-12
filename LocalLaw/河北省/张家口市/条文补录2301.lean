import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第十七条（节选）　市人民政府应当设立保护名录保护专项资金，并制定相关资金申请、使用管理办法，
并列行为核对
-/
def check_31bb5a12b321_17 : Rule := ⟨"市人民政府", "设立保护名录保护专项资金", .none, "制定相关资金申请、使用管理办法"⟩
theorem rule_31bb5a12b321_17 (e : Evidence) :
    review check_31bb5a12b321_17 e = .met ↔ fulfilled check_31bb5a12b321_17 e :=
  met_iff check_31bb5a12b321_17 e
example : tests check_31bb5a12b321_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第二十二条（节选）　张家口堡保护利用需要征收、征用、租赁原住居民房屋的，应当由桥西区人民政府按照相关法律法规规定，依法办理有关手续并予以补偿。
并列行为核对
-/
def check_31bb5a12b321_22 : Rule := ⟨"张家口堡保护利用需要征收、征用、租赁原住居民房屋的，", "由桥西区人民政府按照相关法律法规规定，依法办理有关手续", .none, "予以补偿"⟩
theorem rule_31bb5a12b321_22 (e : Evidence) :
    review check_31bb5a12b321_22 e = .met ↔ fulfilled check_31bb5a12b321_22 e :=
  met_iff check_31bb5a12b321_22 e
example : tests check_31bb5a12b321_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第十一条（节选）　城市大中型公共服务场所的公共停车场和大型居住区的停车场，应当按照无障碍设施工程建设标准设置并标明无障碍停车位。
并列行为核对
-/
def check_6d97ed1f1c34_11 : Rule := ⟨"城市大中型公共服务场所的公共停车场和大型居住区的停车场，", "按照无障碍设施工程建设标准设置", .none, "标明无障碍停车位"⟩
theorem rule_6d97ed1f1c34_11 (e : Evidence) :
    review check_6d97ed1f1c34_11 e = .met ↔ fulfilled check_6d97ed1f1c34_11 e :=
  met_iff check_6d97ed1f1c34_11 e
example : tests check_6d97ed1f1c34_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第八条（节选）　现有探测资料不能满足需要，确需新建探测站（点）的，应当在投入运行后3个月内，按照有关规定将探测站（点）的地理位置、经纬度坐标、探测时段、探测要素、仪器设备、资料传输、存储方式和目的用途等相关信息报气象主管机构备案，并在备案范围内进行探测。
并列行为核对
-/
def check_cdee6ecf3ff7_8 : Rule := ⟨"现有探测资料不能满足需要，确需新建探测站（点）的，", "在投入运行后3个月内，按照有关规定将探测站（点）的地理位置、经纬度坐标、探测时段、探测要素、仪器设备、资料传输、存储方式和目的用途等相关信息报气象主管机构备案", .none, "在备案范围内进行探测"⟩
theorem rule_cdee6ecf3ff7_8 (e : Evidence) :
    review check_cdee6ecf3ff7_8 e = .met ↔ fulfilled check_cdee6ecf3ff7_8 e :=
  met_iff check_cdee6ecf3ff7_8 e
example : tests check_cdee6ecf3ff7_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第二十六条（节选）　业主对公告内容有异议的，筹备组应当研究处理并在首次业主大会会议召开前作出答复。
并列行为核对
-/
def check_499e39475d2a_26 : Rule := ⟨"业主对公告内容有异议的，筹备组", "研究处理", .none, "在首次业主大会会议召开前作出答复"⟩
theorem rule_499e39475d2a_26 (e : Evidence) :
    review check_499e39475d2a_26 e = .met ↔ fulfilled check_499e39475d2a_26 e :=
  met_iff check_499e39475d2a_26 e
example : tests check_499e39475d2a_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第十九条（节选）　在旧城区改建、土地成片开发中，蔚县人民政府应当事先组织进行相关区域内不可移动文物调查，及时开展核定、登记、公布工作，并依法采取保护措施。
并列依据核对
-/
def check_87f7cfd59687_19 : Rule := ⟨"在旧城区改建、土地成片开发中，蔚县人民政府", "事先组织进行相关区域内不可移动文物调查，及时开展核定、登记、公布工作", .legalBasis "依法", "采取保护措施"⟩
theorem rule_87f7cfd59687_19 (e : Evidence) :
    review check_87f7cfd59687_19 e = .met ↔ fulfilled check_87f7cfd59687_19 e :=
  met_iff check_87f7cfd59687_19 e
example : tests check_87f7cfd59687_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
