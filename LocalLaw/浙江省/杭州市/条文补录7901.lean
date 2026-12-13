import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第十九条（节选）　工资集体协商代表应当履行以下职责:（一）收集工资集体协商有关情况和资料；（二）参加工资集体协商，真实反映本方意愿；（三）及时向本方人员公布协商情况，听取本方人员的意见建议，回答本方人员的询问；（四）参加工资集体协商争议的处理；（五）监督工资专项集体合同的履行；（六）法律、法规和规章规定的其他职责。
逐项履行和适用性核对
-/
def check_e54f0ca5cc62_19 : Rule :=
  ⟨"工资集体协商代表应当履行以下职责:", .joint, "收集工资集体协商有关情况和资料", "参加工资集体协商，真实反映本方意愿", ["及时向本方人员公布协商情况，听取本方人员的意见建议，回答本方人员的询问",
   "参加工资集体协商争议的处理",
   "监督工资专项集体合同的履行",
   "法律、法规和规章规定的其他职责"]⟩
theorem rule_e54f0ca5cc62_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e54f0ca5cc62_19 s xs = hit check_e54f0ca5cc62_19.mode ↔
      s = .yes ∧ xs.length = count check_e54f0ca5cc62_19 ∧ witness check_e54f0ca5cc62_19.mode ∈ xs :=
  hit_iff check_e54f0ca5cc62_19 s xs
example : tests check_e54f0ca5cc62_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第三十一条（节选）　行业性、区域性工资集体协商可以包括以下事项：（一）本行业、区域的最低工资标准；（二）本行业、区域的工资调整幅度；（三）本行业、区域同类工种的劳动定额与计件单价；（四）本行业、区域职工加班工资分配办法；（五）其他需要进行行业性、区域性工资集体协商的事项。
逐项可选行为核对
-/
def check_e54f0ca5cc62_31 : Rule :=
  ⟨"行业性、区域性工资集体协商可以包括以下事项：", .option, "本行业、区域的最低工资标准", "本行业、区域的工资调整幅度", ["本行业、区域同类工种的劳动定额与计件单价",
   "本行业、区域职工加班工资分配办法",
   "其他需要进行行业性、区域性工资集体协商的事项"]⟩
theorem rule_e54f0ca5cc62_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e54f0ca5cc62_31 s xs = hit check_e54f0ca5cc62_31.mode ↔
      s = .yes ∧ xs.length = count check_e54f0ca5cc62_31 ∧ witness check_e54f0ca5cc62_31.mode ∈ xs :=
  hit_iff check_e54f0ca5cc62_31 s xs
example : tests check_e54f0ca5cc62_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十八条（节选）　学前教育机构工作人员依法享有下列权利：（一）对本单位的发展规划及重要决策有知情权；（二）参与监督本单位的管理工作；（三）通过工会组织等维护自身合法权益；（四）其他依法享有的权利。
逐项权利行使核对
-/
def check_6414920be96c_38 : Rule :=
  ⟨"学前教育机构工作人员依法享有下列权利：", .right, "对本单位的发展规划及重要决策有知情权", "参与监督本单位的管理工作", ["通过工会组织等维护自身合法权益",
   "其他依法享有的权利"]⟩
theorem rule_6414920be96c_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6414920be96c_38 s xs = hit check_6414920be96c_38.mode ↔
      s = .yes ∧ xs.length = count check_6414920be96c_38 ∧ witness check_6414920be96c_38.mode ∈ xs :=
  hit_iff check_6414920be96c_38 s xs
example : tests check_6414920be96c_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第三十六条（节选）　对有下列行为之一的单位或者个人，居民委员会可以向当地人民政府反映，由当地人民政府对其批评教育，责令限期改正：（一）未经不设区的市、市辖区人民政府或者它的派出机关同意增加居民委员会工作任务的；（二）侵占、平调或者挪用居民委员会财产的；（三）挤占或者不按规定落实居民委员会办公用房的；（四）拒绝、阻碍居民委员会依法执行任务的；（五）其他侵犯居民委员会合法权益的。
择一事由和适用性核对
-/
def check_ce621314ae84_36 : Rule :=
  ⟨"对有下列行为之一的单位或者个人，居民委员会可以向当地人民政府反映，由当地人民政府对其批评教育，责令限期改正：", .trigger, "未经不设区的市、市辖区人民政府或者它的派出机关同意增加居民委员会工作任务的", "侵占、平调或者挪用居民委员会财产的", ["挤占或者不按规定落实居民委员会办公用房的",
   "拒绝、阻碍居民委员会依法执行任务的",
   "其他侵犯居民委员会合法权益的"]⟩
theorem rule_ce621314ae84_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ce621314ae84_36 s xs = hit check_ce621314ae84_36.mode ↔
      s = .yes ∧ xs.length = count check_ce621314ae84_36 ∧ witness check_ce621314ae84_36.mode ∈ xs :=
  hit_iff check_ce621314ae84_36 s xs
example : tests check_ce621314ae84_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第二十条（节选）　有下列情形之一的，可以增加一个安置人口：（一）已婚尚未有子女的；（二）已领取独生子女证的。
择一事由和适用性核对
-/
def check_ba0a3112b7a6_20 : Rule :=
  ⟨"有下列情形之一的，可以增加一个安置人口：", .trigger, "已婚尚未有子女的", "已领取独生子女证的", []⟩
theorem rule_ba0a3112b7a6_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ba0a3112b7a6_20 s xs = hit check_ba0a3112b7a6_20.mode ↔
      s = .yes ∧ xs.length = count check_ba0a3112b7a6_20 ∧ witness check_ba0a3112b7a6_20.mode ∈ xs :=
  hit_iff check_ba0a3112b7a6_20 s xs
example : tests check_ba0a3112b7a6_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第三十二条（节选）　生活垃圾分类投放管理责任人应当履行以下职责：（一）按要求设置、清洁维护生活垃圾收集容器；（二）监督生活垃圾分类投放，对不符合分类投放要求的行为进行指导、劝告；（三）将分类投放的生活垃圾分类驳运至指定集中收置点；（四）将生活垃圾交由有相应资质的单位收集、运输；（五）法律、法规规定的其他职责。
逐项履行和适用性核对
-/
def check_29d522835563_32 : Rule :=
  ⟨"生活垃圾分类投放管理责任人应当履行以下职责：", .joint, "按要求设置、清洁维护生活垃圾收集容器", "监督生活垃圾分类投放，对不符合分类投放要求的行为进行指导、劝告", ["将分类投放的生活垃圾分类驳运至指定集中收置点",
   "将生活垃圾交由有相应资质的单位收集、运输",
   "法律、法规规定的其他职责"]⟩
theorem rule_29d522835563_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_29d522835563_32 s xs = hit check_29d522835563_32.mode ↔
      s = .yes ∧ xs.length = count check_29d522835563_32 ∧ witness check_29d522835563_32.mode ∈ xs :=
  hit_iff check_29d522835563_32 s xs
example : tests check_29d522835563_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第十六条（节选）　机动船舶驾驶员应符合下列条件:（一）身体健康；（二）年龄符合规定标准；（三）初中以上文化程度；（四）掌握有关驾驶规则和操作技能。
逐项履行和适用性核对
-/
def check_e397102dc86f_16 : Rule :=
  ⟨"机动船舶驾驶员应符合下列条件:", .joint, "身体健康", "年龄符合规定标准", ["初中以上文化程度",
   "掌握有关驾驶规则和操作技能"]⟩
theorem rule_e397102dc86f_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e397102dc86f_16 s xs = hit check_e397102dc86f_16.mode ↔
      s = .yes ∧ xs.length = count check_e397102dc86f_16 ∧ witness check_e397102dc86f_16.mode ∈ xs :=
  hit_iff check_e397102dc86f_16 s xs
example : tests check_e397102dc86f_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
