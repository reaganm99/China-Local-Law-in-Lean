import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第三十七条（节选）　用人单位未按规定缴纳和代扣代缴基本养老保险费的，由社会保险行政部门责令限期补缴；
责令限期改正事项核对
-/
def check_4f0a86bc985c_37 : Rule :=
  ⟨"用人单位未按规定缴纳和代扣代缴基本养老保险费的", "社会保险行政部门", "补缴", .deadline⟩
theorem rule_4f0a86bc985c_37 (e : Evidence) :
    review check_4f0a86bc985c_37 e = .matched ↔ confirmed check_4f0a86bc985c_37 e :=
  matched_iff check_4f0a86bc985c_37 e
example : tests check_4f0a86bc985c_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第三十八条（节选）　违反本条例第十六条规定，未取得商品房预售许可证预售商品房的，由市、县（市）、上街区房地产行政主管部门责令停止预售活动，
责令停止事项核对
-/
def check_5ff23682b654_38 : Rule :=
  ⟨"违反本条例第十六条规定，未取得商品房预售许可证预售商品房的", "市、县（市）、上街区房地产行政主管部门", "停止预售活动", .unspecified⟩
theorem rule_5ff23682b654_38 (e : Evidence) :
    review check_5ff23682b654_38 e = .matched ↔ confirmed check_5ff23682b654_38 e :=
  matched_iff check_5ff23682b654_38 e
example : tests check_5ff23682b654_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第四十条（节选）　违反本条例第二十三条第一款规定，将不符合交付使用条件的房屋交付使用的，由市、县（市）、上街区房地产行政主管部门或者其他有关部门依法责令限期改正；
责令限期改正事项核对
-/
def check_5ff23682b654_40 : Rule :=
  ⟨"违反本条例第二十三条第一款规定，将不符合交付使用条件的房屋交付使用的", "市、县（市）、上街区房地产行政主管部门或者其他有关部门依法", "改正", .deadline⟩
theorem rule_5ff23682b654_40 (e : Evidence) :
    review check_5ff23682b654_40 e = .matched ↔ confirmed check_5ff23682b654_40 e :=
  matched_iff check_5ff23682b654_40 e
example : tests check_5ff23682b654_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第四十条（节选）　擅自出租、出借各级人民政府投资的科普场所、设施或以其他形式改变科普场所、设施使用性质，妨碍开展科普活动的，由科学技术行政主管部门会同其他有关部门责令改正；
责令改正事项核对
-/
def check_0ed205d25778_40 : Rule :=
  ⟨"擅自出租、出借各级人民政府投资的科普场所、设施或以其他形式改变科普场所、设施使用性质，妨碍开展科普活动的", "科学技术行政主管部门会同其他有关部门", "改正", .unspecified⟩
theorem rule_0ed205d25778_40 (e : Evidence) :
    review check_0ed205d25778_40 e = .matched ↔ confirmed check_0ed205d25778_40 e :=
  matched_iff check_0ed205d25778_40 e
example : tests check_0ed205d25778_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
