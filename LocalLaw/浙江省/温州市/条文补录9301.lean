import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十三条（节选）　鼓励在符合规划、安全条件以及城市容貌标准的前提下，依法采取下列空间复合利用方式建设全民健身设施：（一）分层供地；（二）建（构）筑物顶层二次利用，且不改变、不影响建设用地主要用途；（三）其他空间复合利用方式。
按项核对政策支持
-/
def check_3a8e44e9d056_13 : Rule :=
  ⟨"鼓励在符合规划、安全条件以及城市容貌标准的前提下，依法采取下列空间复合利用方式建设全民健身设施：", .support, ["分层供地", "建（构）筑物顶层二次利用，且不改变、不影响建设用地主要用途", "其他空间复合利用方式"]⟩
theorem rule_3a8e44e9d056_13 (i : Nat) (e : Evidence) :
    review check_3a8e44e9d056_13 i e = positive check_3a8e44e9d056_13.mode ↔
    e.scope check_3a8e44e9d056_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a8e44e9d056_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a8e44e9d056_13 i e
example : tests check_3a8e44e9d056_13 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十六条（节选）　全民健身设施的管理单位按照下列规定确定：（一）本市各级人民政府投资建设的全民健身设施，由该人民政府确定的单位负责；（二）在公共场所设立的全民健身设施，由公共场所管理单位或者由其委托的管理单位负责；（三）实行物业管理的居民住宅区配套建设的全民健身设施，由物业服务人或者业主依法确定的其他管理单位负责；（四）向公众开放的学校体育健身设施，由学校或者由其委托的单位负责；（五）体育彩票公益金资助建设或者受捐赠的全民健身设施，分别由受资助人、受捐赠人负责。
按项核对办理规定
-/
def check_3a8e44e9d056_16 : Rule :=
  ⟨"全民健身设施的管理单位按照下列规定确定：", .standard, ["本市各级人民政府投资建设的全民健身设施，由该人民政府确定的单位负责", "在公共场所设立的全民健身设施，由公共场所管理单位或者由其委托的管理单位负责", "实行物业管理的居民住宅区配套建设的全民健身设施，由物业服务人或者业主依法确定的其他管理单位负责", "向公众开放的学校体育健身设施，由学校或者由其委托的单位负责", "体育彩票公益金资助建设或者受捐赠的全民健身设施，分别由受资助人、受捐赠人负责"]⟩
theorem rule_3a8e44e9d056_16 (i : Nat) (e : Evidence) :
    review check_3a8e44e9d056_16 i e = positive check_3a8e44e9d056_16.mode ↔
    e.scope check_3a8e44e9d056_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a8e44e9d056_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a8e44e9d056_16 i e
example : tests check_3a8e44e9d056_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第三十六条（节选）　市、县（市、区）体育、教育、财政等部门建立有公众参与的全民健身公共服务年度评估制度，按照下列规定开展评估：（一）体育行政部门组织对全民健身设施开放时间、举办全民健身活动数量、服务人次、服务对象满意度等情况进行评估；（二）教育行政部门会同体育行政部门组织对公办学校体育健身设施向公众开放时间、服务人次、服务对象满意度等情况进行评估；（三）体育行政部门会同财政部门组织对社会力量承接政府购买全民健身公共服务的履约情况进行评估。
按项核对办理规定
-/
def check_3a8e44e9d056_36 : Rule :=
  ⟨"市、县（市、区）体育、教育、财政等部门建立有公众参与的全民健身公共服务年度评估制度，按照下列规定开展评估：", .standard, ["体育行政部门组织对全民健身设施开放时间、举办全民健身活动数量、服务人次、服务对象满意度等情况进行评估", "教育行政部门会同体育行政部门组织对公办学校体育健身设施向公众开放时间、服务人次、服务对象满意度等情况进行评估", "体育行政部门会同财政部门组织对社会力量承接政府购买全民健身公共服务的履约情况进行评估"]⟩
theorem rule_3a8e44e9d056_36 (i : Nat) (e : Evidence) :
    review check_3a8e44e9d056_36 i e = positive check_3a8e44e9d056_36.mode ↔
    e.scope check_3a8e44e9d056_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a8e44e9d056_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a8e44e9d056_36 i e
example : tests check_3a8e44e9d056_36 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十七条（节选）　全民阅读设施管理单位按照下列规定确定:(一)本市各级人民政府设立的公共图书馆,由本级公共图书馆作为管理单位;(二)乡镇人民政府、街道办事处依托基层综合性文化服务中心、农村文化礼堂、新时代文明实践所(站)等设立的全民阅读设施,由乡镇人民政府、街道办事处作为管理单位;(三)城市书房由文化旅游主管部门采取订立合同方式确定管理单位。
按项核对办理规定
-/
def check_880459fb8959_17 : Rule :=
  ⟨"全民阅读设施管理单位按照下列规定确定:", .standard, ["本市各级人民政府设立的公共图书馆,由本级公共图书馆作为管理单位", "乡镇人民政府、街道办事处依托基层综合性文化服务中心、农村文化礼堂、新时代文明实践所(站)等设立的全民阅读设施,由乡镇人民政府、街道办事处作为管理单位", "城市书房由文化旅游主管部门采取订立合同方式确定管理单位"]⟩
theorem rule_880459fb8959_17 (i : Nat) (e : Evidence) :
    review check_880459fb8959_17 i e = positive check_880459fb8959_17.mode ↔
    e.scope check_880459fb8959_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_880459fb8959_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_880459fb8959_17 i e
example : tests check_880459fb8959_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第三十六条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构进行立法调研，应当通过下列方式发挥市人民代表大会代表的作用：（一）就法规草案或者草案修改稿征求有关代表的意见；（二）按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见;（三）必要时,组织有关代表赴代表联络站听取人民群众的意见；（四）其他方式。
按项核对办理要求
-/
def check_e2036c93dbaf_36 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构进行立法调研，应当通过下列方式发挥市人民代表大会代表的作用：", .duty, ["就法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见", "必要时,组织有关代表赴代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_e2036c93dbaf_36 (i : Nat) (e : Evidence) :
    review check_e2036c93dbaf_36 i e = positive check_e2036c93dbaf_36.mode ↔
    e.scope check_e2036c93dbaf_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2036c93dbaf_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e2036c93dbaf_36 i e
example : tests check_e2036c93dbaf_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第十七条（节选）　城市绿化养护管理按照下列规定分工负责：（一）公共绿地由城市绿化行政主管部门负责，尚未移交的，由建设单位负责；（二）单位附属绿地由单位负责；（三）居住、商业、办公等区域内绿地由业主负责；（四）生产绿地由经营单位负责；（五）建设工程范围内保留的树木，在建设期间由建设单位负责；（六）其他绿地由市、县(市、区)人民政府确定的养护管理单位负责。
按项核对办理规定
-/
def check_ef31bf28e3d3_17 : Rule :=
  ⟨"城市绿化养护管理按照下列规定分工负责：", .standard, ["公共绿地由城市绿化行政主管部门负责，尚未移交的，由建设单位负责", "单位附属绿地由单位负责", "居住、商业、办公等区域内绿地由业主负责", "生产绿地由经营单位负责", "建设工程范围内保留的树木，在建设期间由建设单位负责", "其他绿地由市、县(市、区)人民政府确定的养护管理单位负责"]⟩
theorem rule_ef31bf28e3d3_17 (i : Nat) (e : Evidence) :
    review check_ef31bf28e3d3_17 i e = positive check_ef31bf28e3d3_17.mode ↔
    e.scope check_ef31bf28e3d3_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef31bf28e3d3_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ef31bf28e3d3_17 i e
example : tests check_ef31bf28e3d3_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当科学规划、合理布局、建设完善下列设备设施：（一）人行横道、过街天桥、地下通道、停车泊位、公共厕所和垃圾分类投放以及生活垃圾分类处置、污水收集处理等市政设施；（二）盲道、无障碍厕位、无障碍停车泊位等无障碍设施；（三）自动体外除颤仪、母婴室等便利设备设施；（四）其他与文明行为促进有关的设备设施。
按项核对办理要求
-/
def check_32d176ff7408_18 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当科学规划、合理布局、建设完善下列设备设施：", .duty, ["人行横道、过街天桥、地下通道、停车泊位、公共厕所和垃圾分类投放以及生活垃圾分类处置、污水收集处理等市政设施", "盲道、无障碍厕位、无障碍停车泊位等无障碍设施", "自动体外除颤仪、母婴室等便利设备设施", "其他与文明行为促进有关的设备设施"]⟩
theorem rule_32d176ff7408_18 (i : Nat) (e : Evidence) :
    review check_32d176ff7408_18 i e = positive check_32d176ff7408_18.mode ↔
    e.scope check_32d176ff7408_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32d176ff7408_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32d176ff7408_18 i e
example : tests check_32d176ff7408_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第二十六条（节选）　市、县（市、区）人民政府通过下列方式，支持发展投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的新型研究开发机构：（一）引进研究开发机构、高等学校、领军企业以及高层次人才团队设立或者联合组建新型研究开发机构；（二）优化整合研究开发机构、高等学校、民营企业相关领域创新资源，联合建设新型研究开发机构。
按项核对政策支持
-/
def check_d245458ab8c0_26 : Rule :=
  ⟨"市、县（市、区）人民政府通过下列方式，支持发展投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的新型研究开发机构：", .support, ["引进研究开发机构、高等学校、领军企业以及高层次人才团队设立或者联合组建新型研究开发机构", "优化整合研究开发机构、高等学校、民营企业相关领域创新资源，联合建设新型研究开发机构"]⟩
theorem rule_d245458ab8c0_26 (i : Nat) (e : Evidence) :
    review check_d245458ab8c0_26 i e = positive check_d245458ab8c0_26.mode ↔
    e.scope check_d245458ab8c0_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d245458ab8c0_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d245458ab8c0_26 i e
example : tests check_d245458ab8c0_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第二十一条（节选）　轨道交通运营单位应当按照下列要求向乘客提供及时、准确、便捷的运营服务信息：（一）在车站醒目位置公布首末班车时间、轨道交通线网示意图、进出站指示、换乘指示和票价信息；（二）在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息；（三）在车厢提供轨道交通线网示意图、列车运行方向、到站、换乘、开关车门提示等信息；（四）实时提供首末班车时间调整、车站出入口封闭、设施设备故障、限流、封站、甩站、暂停运营等非正常运营信息；（五）在轨道交通线路沿线和各类运营场所的醒目位置，设置保障轨道交通安全运营的各类标志标识。
按项核对办理要求
-/
def check_c206b574bfef_21 : Rule :=
  ⟨"轨道交通运营单位应当按照下列要求向乘客提供及时、准确、便捷的运营服务信息：", .duty, ["在车站醒目位置公布首末班车时间、轨道交通线网示意图、进出站指示、换乘指示和票价信息", "在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息", "在车厢提供轨道交通线网示意图、列车运行方向、到站、换乘、开关车门提示等信息", "实时提供首末班车时间调整、车站出入口封闭、设施设备故障、限流、封站、甩站、暂停运营等非正常运营信息", "在轨道交通线路沿线和各类运营场所的醒目位置，设置保障轨道交通安全运营的各类标志标识"]⟩
theorem rule_c206b574bfef_21 (i : Nat) (e : Evidence) :
    review check_c206b574bfef_21 i e = positive check_c206b574bfef_21.mode ↔
    e.scope check_c206b574bfef_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c206b574bfef_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c206b574bfef_21 i e
example : tests check_c206b574bfef_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
