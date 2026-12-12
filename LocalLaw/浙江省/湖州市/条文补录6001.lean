import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第二十七条（节选）　临时性经营场所的设立应当先听取周边居民的意见，并及时向社会公布。
同案两步履行核对
-/
def check_772446791586_27 : Rule :=
  ⟨"临时性经营场所的设立应当", "先听取周边居民的意见", "并", "及时向社会公布", .must⟩
theorem rule_772446791586_27 (e : Evidence) :
    review check_772446791586_27 e = .met ↔ complete check_772446791586_27 e :=
  met_iff check_772446791586_27 e
example : tests check_772446791586_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第三十四条（节选）　产生生活垃圾的单位和个人，应当按照规定分类投放生活垃圾，不得将未经分类的混合垃圾投入垃圾分类专用容器内。
同案履行及禁止核对
-/
def check_772446791586_34 : Rule :=
  ⟨"产生生活垃圾的单位和个人，应当", "按照规定分类投放生活垃圾", "不得", "将未经分类的混合垃圾投入垃圾分类专用容器内", .mustNot⟩
theorem rule_772446791586_34 (e : Evidence) :
    review check_772446791586_34 e = .met ↔ complete check_772446791586_34 e :=
  met_iff check_772446791586_34 e
example : tests check_772446791586_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二十六条（节选）　市、区县人民政府有关部门和乡镇人民政府、街道办事处应当开展对村级组织成员、村民代表、村民小组长、网格员、人民调解员等的法律知识培训，培育乡村法治带头人、法律明白人、学法守法示范户。
并列行动分别核对
-/
def check_595fdbf562f6_26 : Rule :=
  ⟨"市、区县人民政府有关部门和乡镇人民政府、街道办事处应当", "开展对村级组织成员、村民代表、村民小组长、网格员、人民调解员等的法律知识培训", "", "培育乡村法治带头人、法律明白人、学法守法示范户", .must⟩
theorem rule_595fdbf562f6_26 (e : Evidence) :
    review check_595fdbf562f6_26 e = .met ↔ complete check_595fdbf562f6_26 e :=
  met_iff check_595fdbf562f6_26 e
example : tests check_595fdbf562f6_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第二十七条（节选）　船舶运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料，应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_52f1fd04151d_27 : Rule :=
  ⟨"船舶运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料，应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_52f1fd04151d_27 (e : Evidence) :
    review check_52f1fd04151d_27 e = .met ↔ complete check_52f1fd04151d_27 e :=
  met_iff check_52f1fd04151d_27 e
example : tests check_52f1fd04151d_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第十一条（节选）　建设项目停车配套建设标准应当根据城市交通发展水平适时评估，并动态调整。
同案两步履行核对
-/
def check_613df14624c2_11 : Rule :=
  ⟨"建设项目停车配套建设标准应当", "根据城市交通发展水平适时评估", "并", "动态调整", .must⟩
theorem rule_613df14624c2_11 (e : Evidence) :
    review check_613df14624c2_11 e = .met ↔ complete check_613df14624c2_11 e :=
  met_iff check_613df14624c2_11 e
example : tests check_613df14624c2_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
