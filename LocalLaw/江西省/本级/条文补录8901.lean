import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十七条（节选）　违反本条例第十二条规定，不按照规定的数量和方法抽取样品，或者留样期满后不及时退还样品的，由组织监督检查的行政管理部门或者上级主管部门责令限期改正；
责令限期改正事项核对
-/
def check_4fa737f7272e_37 : Rule :=
  ⟨"违反本条例第十二条规定，不按照规定的数量和方法抽取样品，或者留样期满后不及时退还样品的", "组织监督检查的行政管理部门或者上级主管部门", "改正", .deadline⟩
theorem rule_4fa737f7272e_37 (e : Evidence) :
    review check_4fa737f7272e_37 e = .matched ↔ confirmed check_4fa737f7272e_37 e :=
  matched_iff check_4fa737f7272e_37 e
example : tests check_4fa737f7272e_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第六十条（节选）　违反本办法规定，必须进行招标的项目而不招标的，将必须进行招标的项目化整为零或者以其他任何方式规避招标的，由有关行政监督部门责令限期改正，
责令限期改正事项核对
-/
def check_db8c38cd5f79_60 : Rule :=
  ⟨"违反本办法规定，必须进行招标的项目而不招标的，将必须进行招标的项目化整为零或者以其他任何方式规避招标的", "有关行政监督部门", "改正", .deadline⟩
theorem rule_db8c38cd5f79_60 (e : Evidence) :
    review check_db8c38cd5f79_60 e = .matched ↔ confirmed check_db8c38cd5f79_60 e :=
  matched_iff check_db8c38cd5f79_60 e
example : tests check_db8c38cd5f79_60 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第三十三条（节选）　违反本办法第五条规定，矿山建设工程的安全设施未经验收或者验收不合格擅自投入生产的，由矿山安全监管部门会同矿山行业管理部门责令停止生产，
责令停止事项核对
-/
def check_ff68e9000a86_33 : Rule :=
  ⟨"违反本办法第五条规定，矿山建设工程的安全设施未经验收或者验收不合格擅自投入生产的", "矿山安全监管部门会同矿山行业管理部门", "停止生产", .unspecified⟩
theorem rule_ff68e9000a86_33 (e : Evidence) :
    review check_ff68e9000a86_33 e = .matched ↔ confirmed check_ff68e9000a86_33 e :=
  matched_iff check_ff68e9000a86_33 e
example : tests check_ff68e9000a86_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第三十六条（节选）　违反本办法第十六条规定，未对矿山作业人员进行教育、培训，分配其上岗作业的，由矿山安全监管部门责令改正，
责令改正事项核对
-/
def check_ff68e9000a86_36 : Rule :=
  ⟨"违反本办法第十六条规定，未对矿山作业人员进行教育、培训，分配其上岗作业的", "矿山安全监管部门", "改正", .unspecified⟩
theorem rule_ff68e9000a86_36 (e : Evidence) :
    review check_ff68e9000a86_36 e = .matched ↔ confirmed check_ff68e9000a86_36 e :=
  matched_iff check_ff68e9000a86_36 e
example : tests check_ff68e9000a86_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第三十八条（节选）　矿山企业采掘设计不符合国家安全生产标准及其有关规定或者行业技术规范的，由矿山安全监管部门责令改正；
责令改正事项核对
-/
def check_ff68e9000a86_38 : Rule :=
  ⟨"矿山企业采掘设计不符合国家安全生产标准及其有关规定或者行业技术规范的", "矿山安全监管部门", "改正", .unspecified⟩
theorem rule_ff68e9000a86_38 (e : Evidence) :
    review check_ff68e9000a86_38 e = .matched ↔ confirmed check_ff68e9000a86_38 e :=
  matched_iff check_ff68e9000a86_38 e
example : tests check_ff68e9000a86_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第五十四条（节选）　违反本条例的规定，用人单位既不按比例安排残疾人就业，又不缴纳残疾人就业保障金的，由征缴部门责令限期缴纳；
责令限期改正事项核对
-/
def check_2d81521eaaf1_54 : Rule :=
  ⟨"违反本条例的规定，用人单位既不按比例安排残疾人就业，又不缴纳残疾人就业保障金的", "征缴部门", "缴纳", .deadline⟩
theorem rule_2d81521eaaf1_54 (e : Evidence) :
    review check_2d81521eaaf1_54 e = .matched ↔ confirmed check_2d81521eaaf1_54 e :=
  matched_iff check_2d81521eaaf1_54 e
example : tests check_2d81521eaaf1_54 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第九十条（节选）　违反本条例规定，县级以上人民政府有关主管部门不履行消防安全职责的，由本级人民政府或者上一级有关主管部门责令限期改正，
责令限期改正事项核对
-/
def check_af7a4912421b_90 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府有关主管部门不履行消防安全职责的", "本级人民政府或者上一级有关主管部门", "改正", .deadline⟩
theorem rule_af7a4912421b_90 (e : Evidence) :
    review check_af7a4912421b_90 e = .matched ↔ confirmed check_af7a4912421b_90 e :=
  matched_iff check_af7a4912421b_90 e
example : tests check_af7a4912421b_90 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第十五条（节选）　违反本条例第八条第三款规定的，由烟草专卖主管部门责令其改正，
责令改正事项核对
-/
def check_e30e448815a4_15 : Rule :=
  ⟨"违反本条例第八条第三款规定的", "烟草专卖主管部门", "其改正", .unspecified⟩
theorem rule_e30e448815a4_15 (e : Evidence) :
    review check_e30e448815a4_15 e = .matched ↔ confirmed check_e30e448815a4_15 e :=
  matched_iff check_e30e448815a4_15 e
example : tests check_e30e448815a4_15 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
