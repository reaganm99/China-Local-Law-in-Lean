import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第七条（节选）　申请从事出版物批发业务，应当向有行政许可权的出版行政主管部门提出申请，并提交下列材料：（一）申请书、营业执照正副本；（二）企业章程、管理制度；（三）经营场所的情况及使用权证明；（四）其他依法需要提交的材料。
逐项履行和适用性核对
-/
def check_4a241f85d914_7 : Rule :=
  ⟨"申请从事出版物批发业务，应当向有行政许可权的出版行政主管部门提出申请，并提交下列材料：", .joint, "申请书、营业执照正副本", "企业章程、管理制度", ["经营场所的情况及使用权证明",
   "其他依法需要提交的材料"]⟩
theorem rule_4a241f85d914_7 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4a241f85d914_7 s xs = hit check_4a241f85d914_7.mode ↔
      s = .yes ∧ xs.length = count check_4a241f85d914_7 ∧ witness check_4a241f85d914_7.mode ∈ xs :=
  hit_iff check_4a241f85d914_7 s xs
example : tests check_4a241f85d914_7 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第九条（节选）　申请从事出版物零售业务的，应当向所在地县级人民政府出版行政主管部门提出申请，并提交下列材料：（一）申请书、营业执照正副本；（二）经营场所的情况及使用权证明。
逐项履行和适用性核对
-/
def check_4a241f85d914_9 : Rule :=
  ⟨"申请从事出版物零售业务的，应当向所在地县级人民政府出版行政主管部门提出申请，并提交下列材料：", .joint, "申请书、营业执照正副本", "经营场所的情况及使用权证明", []⟩
theorem rule_4a241f85d914_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4a241f85d914_9 s xs = hit check_4a241f85d914_9.mode ↔
      s = .yes ∧ xs.length = count check_4a241f85d914_9 ∧ witness check_4a241f85d914_9.mode ∈ xs :=
  hit_iff check_4a241f85d914_9 s xs
example : tests check_4a241f85d914_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第三十七条（节选）　经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_b29b9a103b77_37 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：", .trigger, "引用的法律、法规已经修改或者废止", "条文序号错误", ["规定的事项不明确",
   "可能造成理解歧义、执行不当等问题",
   "其他可能影响规范性文件适用的情形"]⟩
theorem rule_b29b9a103b77_37 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b29b9a103b77_37 s xs = hit check_b29b9a103b77_37.mode ↔
      s = .yes ∧ xs.length = count check_b29b9a103b77_37 ∧ witness check_b29b9a103b77_37.mode ∈ xs :=
  hit_iff check_b29b9a103b77_37 s xs
example : tests check_b29b9a103b77_37 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第十八条（节选）　有下列情形之一的，终止土地承包合同，依法收回农村土地承包经营权证等证书：（一）承包方提出书面申请，自愿交回全部承包土地的；（二）承包方全家迁入设区的市，转为非农业户口的；（三）政府组织调庄的迁出农牧户，在迁入地落户并取得土地承包经营权的；（四）承包期内，承包方家庭成员全部死亡的；（五）承包的土地被全部依法征收或者占用的。
择一事由和适用性核对
-/
def check_3f743455ffc4_18 : Rule :=
  ⟨"有下列情形之一的，终止土地承包合同，依法收回农村土地承包经营权证等证书：", .trigger, "承包方提出书面申请，自愿交回全部承包土地的", "承包方全家迁入设区的市，转为非农业户口的", ["政府组织调庄的迁出农牧户，在迁入地落户并取得土地承包经营权的",
   "承包期内，承包方家庭成员全部死亡的",
   "承包的土地被全部依法征收或者占用的"]⟩
theorem rule_3f743455ffc4_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3f743455ffc4_18 s xs = hit check_3f743455ffc4_18.mode ↔
      s = .yes ∧ xs.length = count check_3f743455ffc4_18 ∧ witness check_3f743455ffc4_18.mode ∈ xs :=
  hit_iff check_3f743455ffc4_18 s xs
example : tests check_3f743455ffc4_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第二十五条（节选）　代表性项目保护单位应当具备下列条件：（一）具有法人资格、相应的机构和人员;（二）有代表性传承人或者掌握相对完整的项目资料;（三）具有实施项目保护的能力和相应措施;（四）具备开展项目传承、传播活动的场所或者设施。
逐项履行和适用性核对
-/
def check_5c83bb455641_25 : Rule :=
  ⟨"代表性项目保护单位应当具备下列条件：", .joint, "具有法人资格、相应的机构和人员", "有代表性传承人或者掌握相对完整的项目资料", ["具有实施项目保护的能力和相应措施",
   "具备开展项目传承、传播活动的场所或者设施"]⟩
theorem rule_5c83bb455641_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5c83bb455641_25 s xs = hit check_5c83bb455641_25.mode ↔
      s = .yes ∧ xs.length = count check_5c83bb455641_25 ∧ witness check_5c83bb455641_25.mode ∈ xs :=
  hit_iff check_5c83bb455641_25 s xs
example : tests check_5c83bb455641_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第三十六条（节选）　决算报告应当包括下列内容：（一）贯彻落实国家及本地区国民经济和社会发展重大方针政策和决策部署的主要情况;（二）重大收支政策落实情况;（三）收入和支出预算调整及决算情况，收支平衡情况及其与本级人民代表大会审议的年度预算执行报告所反映情况的差异及原因;（四）政府债务规模、结构、使用、偿还、项目实施绩效情况，重大建设项目资金到位、项目实施、资金管理等阶段性情况;（五）重点支出和重大投资项目预算的执行情况及资金使用绩效总体情况;（六）财政管理与改革的推进情况;（七）其他需要报告的事项。
逐项履行和适用性核对
-/
def check_0da8de37db15_36 : Rule :=
  ⟨"决算报告应当包括下列内容：", .joint, "贯彻落实国家及本地区国民经济和社会发展重大方针政策和决策部署的主要情况", "重大收支政策落实情况", ["收入和支出预算调整及决算情况，收支平衡情况及其与本级人民代表大会审议的年度预算执行报告所反映情况的差异及原因",
   "政府债务规模、结构、使用、偿还、项目实施绩效情况，重大建设项目资金到位、项目实施、资金管理等阶段性情况",
   "重点支出和重大投资项目预算的执行情况及资金使用绩效总体情况",
   "财政管理与改革的推进情况",
   "其他需要报告的事项"]⟩
theorem rule_0da8de37db15_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0da8de37db15_36 s xs = hit check_0da8de37db15_36.mode ↔
      s = .yes ∧ xs.length = count check_0da8de37db15_36 ∧ witness check_0da8de37db15_36.mode ∈ xs :=
  hit_iff check_0da8de37db15_36 s xs
example : tests check_0da8de37db15_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第二十一条（节选）　高速公路的养护作业应当遵守下列规定:（一）养护作业单位应当按照国家有关规定设置养护作业区，实行作业交通控制；（二）养护作业现场应当设置安全作业设施和标志，开启防撞预警系统或者危险报警闪光灯，养护作业人员应当穿着统一的安全标志服；（三）养护车辆作业时，应当避开车辆通行高峰期，确定合理时段进行施工养护，减少对通行车辆的影响；（四）养护作业完毕，养护作业单位应当立即清除作业现场或者道路上的障碍物，消除安全隐患恢复通行。
逐项履行和适用性核对
-/
def check_32250ed8d37c_21 : Rule :=
  ⟨"高速公路的养护作业应当遵守下列规定:", .joint, "养护作业单位应当按照国家有关规定设置养护作业区，实行作业交通控制", "养护作业现场应当设置安全作业设施和标志，开启防撞预警系统或者危险报警闪光灯，养护作业人员应当穿着统一的安全标志服", ["养护车辆作业时，应当避开车辆通行高峰期，确定合理时段进行施工养护，减少对通行车辆的影响",
   "养护作业完毕，养护作业单位应当立即清除作业现场或者道路上的障碍物，消除安全隐患恢复通行"]⟩
theorem rule_32250ed8d37c_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_32250ed8d37c_21 s xs = hit check_32250ed8d37c_21.mode ↔
      s = .yes ∧ xs.length = count check_32250ed8d37c_21 ∧ witness check_32250ed8d37c_21.mode ∈ xs :=
  hit_iff check_32250ed8d37c_21 s xs
example : tests check_32250ed8d37c_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
