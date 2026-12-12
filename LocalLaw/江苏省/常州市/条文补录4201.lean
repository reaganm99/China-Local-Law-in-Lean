import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第十条（节选）　一个物业管理区域内，符合下列条件之一的，应当召开首次业主大会会议：（一）房屋出售并交付使用的专有部分面积占比达到百分之五十以上；（二）业主已入住户数的比例达到百分之五十以上。
列举条件择一核对
-/
def check_b8e68550ffb2_10 : Rule := ⟨"一个物业管理区域内，符合", "下列条件之一的，应当召开首次业主大会会议",
    "房屋出售并交付使用的专有部分面积占比达到百分之五十以上", "业主已入住户数的比例达到百分之五十以上", [], none⟩
theorem rule_b8e68550ffb2_10 (e : Evidence) :
    review check_b8e68550ffb2_10 e = .triggered ↔ hit check_b8e68550ffb2_10 e :=
  hit_iff check_b8e68550ffb2_10 e
example : tests check_b8e68550ffb2_10 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第二十九条（节选）　业主委员会有下列情形之一的，县级市（区）物业管理主管部门或者街道办事处（镇人民政府）应当责令限期改正；拒不改正的，由街道办事处（镇人民政府）指导、协助业主组织召开业主大会会议，调整或者重新选举产生业主委员会：（一）不履行业主委员会职责；（二）违反本条例第二十七条规定，侵害业主合法权益，情节严重；（三）不按照规定履行业主委员会职责，严重影响社区和谐稳定和正常生活秩序，群众反映较大。
列举情形择一核对
-/
def check_b8e68550ffb2_29 : Rule := ⟨"业主委员会有", "下列情形之一的，县级市（区）物业管理主管部门或者街道办事处（镇人民政府）应当责令限期改正；拒不改正的，由街道办事处（镇人民政府）指导、协助业主组织召开业主大会会议，调整或者重新选举产生业主委员会",
    "不履行业主委员会职责", "违反本条例第二十七条规定，侵害业主合法权益，情节严重", ["不按照规定履行业主委员会职责，严重影响社区和谐稳定和正常生活秩序，群众反映较大"], none⟩
theorem rule_b8e68550ffb2_29 (e : Evidence) :
    review check_b8e68550ffb2_29 e = .triggered ↔ hit check_b8e68550ffb2_29 e :=
  hit_iff check_b8e68550ffb2_29 e
example : tests check_b8e68550ffb2_29 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会制定的地方性法规，有下列情形之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
列举情形择一核对
-/
def check_35f278c2ae71_67 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，有", "下列情形之一的，由常务委员会解释",
    "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", [], none⟩
theorem rule_35f278c2ae71_67 (e : Evidence) :
    review check_35f278c2ae71_67 e = .triggered ↔ hit check_35f278c2ae71_67 e :=
  hit_iff check_35f278c2ae71_67 e
example : tests check_35f278c2ae71_67 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第十条（节选）　未公布为文物保护单位，也未登记为不可移动文物，具有下列条件之一的建筑物、构筑物，市、辖市人民政府可以确定公布为历史建筑：（一）与重要历史事件、历史名人相关联；（二）在城市发展与建设史上具有代表性；（三）在某一行业发展史上具有代表性；（四）具有纪念、教育等历史文化意义；（五）反映一定时期的建筑设计风格，具有典型性；（六）建筑样式与细部等具有一定的艺术特色和价值；（七）反映所在地域或者民族的建筑艺术特点；（八）在城市或者乡村一定地域内具有标志性或者象征性，具有群体心理认同感；（九）著名建筑师的代表作品；（十）建筑材料、结构、施工技术反映当时的建筑工程技术和科技水平；（十一）建筑形体组合或者空间布局在一定时期具有先进性；（十二）具有其他价值特色的建筑。
列举条件择一核对
-/
def check_b939f66f4944_10 : Rule := ⟨"未公布为文物保护单位，也未登记为不可移动文物，具有", "下列条件之一的建筑物、构筑物，市、辖市人民政府可以确定公布为历史建筑",
    "与重要历史事件、历史名人相关联", "在城市发展与建设史上具有代表性", ["在某一行业发展史上具有代表性", "具有纪念、教育等历史文化意义", "反映一定时期的建筑设计风格，具有典型性", "建筑样式与细部等具有一定的艺术特色和价值", "反映所在地域或者民族的建筑艺术特点", "在城市或者乡村一定地域内具有标志性或者象征性，具有群体心理认同感", "著名建筑师的代表作品", "建筑材料、结构、施工技术反映当时的建筑工程技术和科技水平", "建筑形体组合或者空间布局在一定时期具有先进性", "具有其他价值特色的建筑"], none⟩
theorem rule_b939f66f4944_10 (e : Evidence) :
    review check_b939f66f4944_10 e = .triggered ↔ hit check_b939f66f4944_10 e :=
  hit_iff check_b939f66f4944_10 e
example : tests check_b939f66f4944_10 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
