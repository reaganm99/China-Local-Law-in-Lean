import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第三十一条（节选）　市人大常委会法工委应当每年向常委会专项报告开展备案审查工作的情况，
逐年办理
-/
def check_3d27038124b3_31 : Rule := ⟨.period, "市人大常委会法工委", "每年", "向常委会专项报告开展备案审查工作的情况"⟩
theorem rule_3d27038124b3_31 (e : Evidence) :
    review check_3d27038124b3_31 e = .complete ↔ fulfilled check_3d27038124b3_31 e :=
  complete_iff check_3d27038124b3_31 e
example : tests check_3d27038124b3_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第四十二条（节选）　修改情况应当及时向常务委员会会议报告。
及时办理
-/
def check_6cb0dcf265d9_42 : Rule := ⟨.time, "修改情况", "及时", "向常务委员会会议报告"⟩
theorem rule_6cb0dcf265d9_42 (e : Evidence) :
    review check_6cb0dcf265d9_42 e = .complete ↔ fulfilled check_6cb0dcf265d9_42 e :=
  complete_iff check_6cb0dcf265d9_42 e
example : tests check_6cb0dcf265d9_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第四十三条（节选）　地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在市人民代表大会常务委员会公报、中国人大网、陕西人大网、咸阳人大网以及咸阳日报等全市范围内发行的报纸上刊载。
及时办理
-/
def check_6cb0dcf265d9_43 : Rule := ⟨.time, "地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在市人民代表大会常务委员会公报、中国人大网、陕西人大网、咸阳人大网以及咸阳日报等全市范围内发行的报纸上刊载"⟩
theorem rule_6cb0dcf265d9_43 (e : Evidence) :
    review check_6cb0dcf265d9_43 e = .complete ↔ fulfilled check_6cb0dcf265d9_43 e :=
  complete_iff check_6cb0dcf265d9_43 e
example : tests check_6cb0dcf265d9_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第十三条（节选）　公安机关应当向社会公布养犬登记办理场所，
社会公开
-/
def check_8c3326efec32_13 : Rule := ⟨.publicNotice, "公安机关", "向社会", "公布养犬登记办理场所"⟩
theorem rule_8c3326efec32_13 (e : Evidence) :
    review check_8c3326efec32_13 e = .complete ↔ fulfilled check_8c3326efec32_13 e :=
  complete_iff check_8c3326efec32_13 e
example : tests check_8c3326efec32_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第二十二条（节选）　管理服务费的收取和使用情况应当定期向社会公布。
周期办理
-/
def check_8c3326efec32_22 : Rule := ⟨.period, "管理服务费的收取和使用情况", "定期", "向社会公布"⟩
theorem rule_8c3326efec32_22 (e : Evidence) :
    review check_8c3326efec32_22 e = .complete ↔ fulfilled check_8c3326efec32_22 e :=
  complete_iff check_8c3326efec32_22 e
example : tests check_8c3326efec32_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第二十八条（节选）　环境卫生主管部门应当会同商务部门加强再生资源回收体系和生活垃圾分类体系的衔接。
会同办理
-/
def check_ae5fe15a34b6_28 : Rule := ⟨.joint, "环境卫生主管部门", "会同商务部门", "加强再生资源回收体系和生活垃圾分类体系的衔接"⟩
theorem rule_ae5fe15a34b6_28 (e : Evidence) :
    review check_ae5fe15a34b6_28 e = .complete ↔ fulfilled check_ae5fe15a34b6_28 e :=
  complete_iff check_ae5fe15a34b6_28 e
example : tests check_ae5fe15a34b6_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第三十条（节选）　单位生产、销售、进口对被列入强制回收名录的产品和包装物，应当按照国家有关规定进行回收。
依指定依据办理
-/
def check_ae5fe15a34b6_30 : Rule := ⟨.basis, "单位生产、销售、进口对被列入强制回收名录的产品和包装物，", "按照国家有关规定", "进行回收"⟩
theorem rule_ae5fe15a34b6_30 (e : Evidence) :
    review check_ae5fe15a34b6_30 e = .complete ↔ fulfilled check_ae5fe15a34b6_30 e :=
  complete_iff check_ae5fe15a34b6_30 e
example : tests check_ae5fe15a34b6_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第三十二条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政等部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_ae5fe15a34b6_32 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政等部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_ae5fe15a34b6_32 (e : Evidence) :
    review check_ae5fe15a34b6_32 e = .complete ↔ fulfilled check_ae5fe15a34b6_32 e :=
  complete_iff check_ae5fe15a34b6_32 e
example : tests check_ae5fe15a34b6_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第四十一条（节选）　可回收物和有害垃圾应当定期定点收集，
周期办理
-/
def check_ae5fe15a34b6_41 : Rule := ⟨.period, "可回收物和有害垃圾", "定期", "定点收集"⟩
theorem rule_ae5fe15a34b6_41 (e : Evidence) :
    review check_ae5fe15a34b6_41 e = .complete ↔ fulfilled check_ae5fe15a34b6_41 e :=
  complete_iff check_ae5fe15a34b6_41 e
example : tests check_ae5fe15a34b6_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第十四条（节选）　县（市、区）文化主管部门应当定期组织辖区内的国家、省、市、县级代表性传承人免费体检。
周期办理
-/
def check_f014826b5d4c_14 : Rule := ⟨.period, "县（市、区）文化主管部门", "定期", "组织辖区内的国家、省、市、县级代表性传承人免费体检"⟩
theorem rule_f014826b5d4c_14 (e : Evidence) :
    review check_f014826b5d4c_14 e = .complete ↔ fulfilled check_f014826b5d4c_14 e :=
  complete_iff check_f014826b5d4c_14 e
example : tests check_f014826b5d4c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
