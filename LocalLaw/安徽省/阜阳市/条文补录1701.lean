import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强数字政府建设，
加强工作
-/
def check_3c6a2eefc720_25 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "数字政府建设"⟩
theorem rule_3c6a2eefc720_25 (e : Evidence) :
    review check_3c6a2eefc720_25 e = .missing ↔ gap check_3c6a2eefc720_25 e :=
  gap_iff check_3c6a2eefc720_25 e
example : tests check_3c6a2eefc720_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第四十三条（节选）　市、县（市、区）人民政府及有关部门应当加强行政裁量基准制定和管理工作，
加强工作
-/
def check_3c6a2eefc720_43 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "行政裁量基准制定和管理工作"⟩
theorem rule_3c6a2eefc720_43 (e : Evidence) :
    review check_3c6a2eefc720_43 e = .missing ↔ gap check_3c6a2eefc720_43 e :=
  gap_iff check_3c6a2eefc720_43 e
example : tests check_3c6a2eefc720_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对住宅小区物业管理工作的组织领导，
加强工作
-/
def check_abd2098a1b60_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对住宅小区物业管理工作的组织领导"⟩
theorem rule_abd2098a1b60_4 (e : Evidence) :
    review check_abd2098a1b60_4 e = .missing ↔ gap check_abd2098a1b60_4 e :=
  gap_iff check_abd2098a1b60_4 e
example : tests check_abd2098a1b60_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_4f3fb5581378_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_4f3fb5581378_4 (e : Evidence) :
    review check_4f3fb5581378_4 e = .missing ↔ gap check_4f3fb5581378_4 e :=
  gap_iff check_4f3fb5581378_4 e
example : tests check_4f3fb5581378_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强依法养犬、文明养犬以及狂犬病防治等宣传教育。
加强工作
-/
def check_4f3fb5581378_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "依法养犬、文明养犬以及狂犬病防治等宣传教育"⟩
theorem rule_4f3fb5581378_8 (e : Evidence) :
    review check_4f3fb5581378_8 e = .missing ↔ gap check_4f3fb5581378_8 e :=
  gap_iff check_4f3fb5581378_8 e
example : tests check_4f3fb5581378_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_9747cfaed074_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_9747cfaed074_4 (e : Evidence) :
    review check_9747cfaed074_4 e = .missing ↔ gap check_9747cfaed074_4 e :=
  gap_iff check_9747cfaed074_4 e
example : tests check_9747cfaed074_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第二十条（节选）　排水主管部门应当加强对排水户自建排水设施排放口设置、预处理设施以及水质、水量检测设施建设的指导和监督；
加强工作
-/
def check_7cad9ed62e72_20 : Rule := ⟨"排水主管部门", .strengthen, "对排水户自建排水设施排放口设置、预处理设施以及水质、水量检测设施建设的指导和监督"⟩
theorem rule_7cad9ed62e72_20 (e : Evidence) :
    review check_7cad9ed62e72_20 e = .missing ↔ gap check_7cad9ed62e72_20 e :=
  gap_iff check_7cad9ed62e72_20 e
example : tests check_7cad9ed62e72_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内城市绿化工作的领导，
加强工作
-/
def check_a46551985046_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内城市绿化工作的领导"⟩
theorem rule_a46551985046_4 (e : Evidence) :
    review check_a46551985046_4 e = .missing ↔ gap check_a46551985046_4 e :=
  gap_iff check_a46551985046_4 e
example : tests check_a46551985046_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_20b1da958355_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_20b1da958355_3 (e : Evidence) :
    review check_20b1da958355_3 e = .missing ↔ gap check_20b1da958355_3 e :=
  gap_iff check_20b1da958355_3 e
example : tests check_20b1da958355_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第五条（节选）　市、县（市、区）人民政府及其有关部门应当加强燃气法律、法规和安全知识的宣传，
加强工作
-/
def check_20b1da958355_5 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "燃气法律、法规和安全知识的宣传"⟩
theorem rule_20b1da958355_5 (e : Evidence) :
    review check_20b1da958355_5 e = .missing ↔ gap check_20b1da958355_5 e :=
  gap_iff check_20b1da958355_5 e
example : tests check_20b1da958355_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第十二条（节选）　市、县（市、区）人民政府燃气管理部门应当组织编制燃气应急保障供应预案，
组织活动
-/
def check_20b1da958355_12 : Rule := ⟨"市、县（市、区）人民政府燃气管理部门", .organize, "编制燃气应急保障供应预案"⟩
theorem rule_20b1da958355_12 (e : Evidence) :
    review check_20b1da958355_12 e = .missing ↔ gap check_20b1da958355_12 e :=
  gap_iff check_20b1da958355_12 e
example : tests check_20b1da958355_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第二十七条（节选）　市、县（市、区）人民政府及精神文明建设工作机构应当组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动。
组织开展活动
-/
def check_a05c95beddff_27 : Rule := ⟨"市、县（市、区）人民政府及精神文明建设工作机构", .organizeConduct, "文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动"⟩
theorem rule_a05c95beddff_27 (e : Evidence) :
    review check_a05c95beddff_27 e = .missing ↔ gap check_a05c95beddff_27 e :=
  gap_iff check_a05c95beddff_27 e
example : tests check_a05c95beddff_27 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第十条（节选）　市和县（市、区）人民政府应当组织编制生活垃圾治理规划。
组织活动
-/
def check_3e9bab3be2d2_10 : Rule := ⟨"市和县（市、区）人民政府", .organize, "编制生活垃圾治理规划"⟩
theorem rule_3e9bab3be2d2_10 (e : Evidence) :
    review check_3e9bab3be2d2_10 e = .missing ↔ gap check_3e9bab3be2d2_10 e :=
  gap_iff check_3e9bab3be2d2_10 e
example : tests check_3e9bab3be2d2_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当加强饮用水水源保护法律法规和科学知识的宣传教育，
加强工作
-/
def check_52420e97313a_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "饮用水水源保护法律法规和科学知识的宣传教育"⟩
theorem rule_52420e97313a_9 (e : Evidence) :
    review check_52420e97313a_9 e = .missing ↔ gap check_52420e97313a_9 e :=
  gap_iff check_52420e97313a_9 e
example : tests check_52420e97313a_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强饮用水水源及其周边环境综合整治，
加强工作
-/
def check_52420e97313a_20 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "饮用水水源及其周边环境综合整治"⟩
theorem rule_52420e97313a_20 (e : Evidence) :
    review check_52420e97313a_20 e = .missing ↔ gap check_52420e97313a_20 e :=
  gap_iff check_52420e97313a_20 e
example : tests check_52420e97313a_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当组织生态环境、城乡建设、水行政、卫生健康等部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况。
组织活动
-/
def check_52420e97313a_24 : Rule := ⟨"市、县（市、区）人民政府", .organize, "生态环境、城乡建设、水行政、卫生健康等部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况"⟩
theorem rule_52420e97313a_24 (e : Evidence) :
    review check_52420e97313a_24 e = .missing ↔ gap check_52420e97313a_24 e :=
  gap_iff check_52420e97313a_24 e
example : tests check_52420e97313a_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
