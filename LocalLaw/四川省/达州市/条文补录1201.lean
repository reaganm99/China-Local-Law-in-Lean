import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六十条（节选）　市人民代表大会及其常务委员会制定的地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，应当及时在达州市人民代表大会常务委员会公报、达州日报和达州人大网上刊载。
及时办理
-/
def check_3ff67212623f_60 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定的地方性法规公布后，其公告、法规文本以及法规草案的说明、审议结果报告等，", "及时", "在达州市人民代表大会常务委员会公报、达州日报和达州人大网上刊载"⟩
theorem rule_3ff67212623f_60 (e : Evidence) :
    review check_3ff67212623f_60 e = .complete ↔ fulfilled check_3ff67212623f_60 e :=
  complete_iff check_3ff67212623f_60 e
example : tests check_3ff67212623f_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二十条（节选）　申请人按照要求补正材料后，行政审批职能部门应当及时出具办理结果意见，
及时办理
-/
def check_3940ffaaecd4_20 : Rule := ⟨.time, "申请人按照要求补正材料后，行政审批职能部门", "及时", "出具办理结果意见"⟩
theorem rule_3940ffaaecd4_20 (e : Evidence) :
    review check_3940ffaaecd4_20 e = .complete ↔ fulfilled check_3940ffaaecd4_20 e :=
  complete_iff check_3940ffaaecd4_20 e
example : tests check_3940ffaaecd4_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二十四条（节选）　市、县级人民政府及其有关部门（单位）应当定期对其制定的惠企政策执行情况进行监督检查和评估，
周期办理
-/
def check_3940ffaaecd4_24 : Rule := ⟨.period, "市、县级人民政府及其有关部门（单位）", "定期", "对其制定的惠企政策执行情况进行监督检查和评估"⟩
theorem rule_3940ffaaecd4_24 (e : Evidence) :
    review check_3940ffaaecd4_24 e = .complete ↔ fulfilled check_3940ffaaecd4_24 e :=
  complete_iff check_3940ffaaecd4_24 e
example : tests check_3940ffaaecd4_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第三十一条（节选）　市、县级人民政府及其有关部门（单位）应当按照国家有关规定建立健全以信用为基础的分级分类监管制度，
依指定依据办理
-/
def check_3940ffaaecd4_31 : Rule := ⟨.basis, "市、县级人民政府及其有关部门（单位）", "按照国家有关规定", "建立健全以信用为基础的分级分类监管制度"⟩
theorem rule_3940ffaaecd4_31 (e : Evidence) :
    review check_3940ffaaecd4_31 e = .complete ↔ fulfilled check_3940ffaaecd4_31 e :=
  complete_iff check_3940ffaaecd4_31 e
example : tests check_3940ffaaecd4_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第八条（节选）　市、县级人民政府文物主管部门应当会同人力资源和社会保障部门建立引进和培养巴遗址遗迹保护专业人才机制。
会同办理
-/
def check_0938bb995836_8 : Rule := ⟨.joint, "市、县级人民政府文物主管部门", "会同人力资源和社会保障部门", "建立引进和培养巴遗址遗迹保护专业人才机制"⟩
theorem rule_0938bb995836_8 (e : Evidence) :
    review check_0938bb995836_8 e = .complete ↔ fulfilled check_0938bb995836_8 e :=
  complete_iff check_0938bb995836_8 e
example : tests check_0938bb995836_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十二条（节选）　招牌污渍明显、残缺破损的，设置者应当及时清洗、维修、更换。
及时办理
-/
def check_efa1d446a626_32 : Rule := ⟨.time, "招牌污渍明显、残缺破损的，设置者", "及时", "清洗、维修、更换"⟩
theorem rule_efa1d446a626_32 (e : Evidence) :
    review check_efa1d446a626_32 e = .complete ↔ fulfilled check_efa1d446a626_32 e :=
  complete_iff check_efa1d446a626_32 e
example : tests check_efa1d446a626_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四十九条（节选）　市容环境卫生主管部门应当定期对其监测、评价结果进行复查。
周期办理
-/
def check_efa1d446a626_49 : Rule := ⟨.period, "市容环境卫生主管部门", "定期", "对其监测、评价结果进行复查"⟩
theorem rule_efa1d446a626_49 (e : Evidence) :
    review check_efa1d446a626_49 e = .complete ↔ fulfilled check_efa1d446a626_49 e :=
  complete_iff check_efa1d446a626_49 e
example : tests check_efa1d446a626_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第二十四条（节选）　县级人民政府住房城乡建设主管部门、街道办事处（乡镇人民政府）应当定期组织开展业主委员会成员培训，
周期办理
-/
def check_098003c0081d_24 : Rule := ⟨.period, "县级人民政府住房城乡建设主管部门、街道办事处（乡镇人民政府）", "定期", "组织开展业主委员会成员培训"⟩
theorem rule_098003c0081d_24 (e : Evidence) :
    review check_098003c0081d_24 e = .complete ↔ fulfilled check_098003c0081d_24 e :=
  complete_iff check_098003c0081d_24 e
example : tests check_098003c0081d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第三十条（节选）　市、县级人民政府价格行政主管部门应当会同同级住房城乡建设主管部门根据省人民政府定价目录，
会同办理
-/
def check_098003c0081d_30 : Rule := ⟨.joint, "市、县级人民政府价格行政主管部门", "会同同级住房城乡建设主管部门", "根据省人民政府定价目录"⟩
theorem rule_098003c0081d_30 (e : Evidence) :
    review check_098003c0081d_30 e = .complete ↔ fulfilled check_098003c0081d_30 e :=
  complete_iff check_098003c0081d_30 e
example : tests check_098003c0081d_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十三条（节选）　红色文化遗存出现重大险情或者隐患，县级人民政府文化体育和旅游部门应当及时采取抢救性措施予以保护，
及时办理
-/
def check_79bd50ab3973_23 : Rule := ⟨.time, "红色文化遗存出现重大险情或者隐患，县级人民政府文化体育和旅游部门", "及时", "采取抢救性措施予以保护"⟩
theorem rule_79bd50ab3973_23 (e : Evidence) :
    review check_79bd50ab3973_23 e = .complete ↔ fulfilled check_79bd50ab3973_23 e :=
  complete_iff check_79bd50ab3973_23 e
example : tests check_79bd50ab3973_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第二十六条（节选）　违法建设危害或者可能危害社会公共安全的，查处机关应当立即采取应急措施，
立即办理
-/
def check_6ac9d1651f08_26 : Rule := ⟨.time, "违法建设危害或者可能危害社会公共安全的，查处机关", "立即", "采取应急措施"⟩
theorem rule_6ac9d1651f08_26 (e : Evidence) :
    review check_6ac9d1651f08_26 e = .complete ↔ fulfilled check_6ac9d1651f08_26 e :=
  complete_iff check_6ac9d1651f08_26 e
example : tests check_6ac9d1651f08_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第十三条（节选）　市、县（市、区）人民政府有关主管部门应当定期对相关从业人员进行培训，
周期办理
-/
def check_545de03d9714_13 : Rule := ⟨.period, "市、县（市、区）人民政府有关主管部门", "定期", "对相关从业人员进行培训"⟩
theorem rule_545de03d9714_13 (e : Evidence) :
    review check_545de03d9714_13 e = .complete ↔ fulfilled check_545de03d9714_13 e :=
  complete_iff check_545de03d9714_13 e
example : tests check_545de03d9714_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第十八条（节选）　市、县（市、区）人民政府中医药主管部门应当会同科技、农业农村、林业等有关主管部门加强对野生药用植物良种繁育和种植技术的指导，
会同办理
-/
def check_545de03d9714_18 : Rule := ⟨.joint, "市、县（市、区）人民政府中医药主管部门", "会同科技、农业农村、林业等有关主管部门", "加强对野生药用植物良种繁育和种植技术的指导"⟩
theorem rule_545de03d9714_18 (e : Evidence) :
    review check_545de03d9714_18 e = .complete ↔ fulfilled check_545de03d9714_18 e :=
  complete_iff check_545de03d9714_18 e
example : tests check_545de03d9714_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
