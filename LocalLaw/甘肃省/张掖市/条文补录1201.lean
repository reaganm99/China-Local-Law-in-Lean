import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第七条（节选）　张掖国家地质公园管理局应当向社会公布投诉、举报的电话、电子邮箱、通信地址等，
社会公开
-/
def check_b7e42252e9a9_7 : Rule := ⟨.publicNotice, "张掖国家地质公园管理局", "向社会", "公布投诉、举报的电话、电子邮箱、通信地址等"⟩
theorem rule_b7e42252e9a9_7 (e : Evidence) :
    review check_b7e42252e9a9_7 e = .complete ↔ fulfilled check_b7e42252e9a9_7 e :=
  complete_iff check_b7e42252e9a9_7 e
example : tests check_b7e42252e9a9_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第十九条（节选）　竣工后，施工方应当及时恢复周围环境原貌。
及时办理
-/
def check_b7e42252e9a9_19 : Rule := ⟨.time, "竣工后，施工方", "及时", "恢复周围环境原貌"⟩
theorem rule_b7e42252e9a9_19 (e : Evidence) :
    review check_b7e42252e9a9_19 e = .complete ↔ fulfilled check_b7e42252e9a9_19 e :=
  complete_iff check_b7e42252e9a9_19 e
example : tests check_b7e42252e9a9_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第九条（节选）　市、县（区）林业和草原主管部门应当会同自然资源、农业农村、交通运输、水务等相关部门编制本行政区域内农田防护林建设专项规划。
会同办理
-/
def check_2f7c55b5111f_9 : Rule := ⟨.joint, "市、县（区）林业和草原主管部门", "会同自然资源、农业农村、交通运输、水务等相关部门", "编制本行政区域内农田防护林建设专项规划"⟩
theorem rule_2f7c55b5111f_9 (e : Evidence) :
    review check_2f7c55b5111f_9 e = .complete ↔ fulfilled check_2f7c55b5111f_9 e :=
  complete_iff check_2f7c55b5111f_9 e
example : tests check_2f7c55b5111f_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第十条（节选）　项目建设管理单位应当会同林业和草原等主管部门对项目进行共同验收。
会同办理
-/
def check_2f7c55b5111f_10 : Rule := ⟨.joint, "项目建设管理单位", "会同林业和草原等主管部门", "对项目进行共同验收"⟩
theorem rule_2f7c55b5111f_10 (e : Evidence) :
    review check_2f7c55b5111f_10 e = .complete ↔ fulfilled check_2f7c55b5111f_10 e :=
  complete_iff check_2f7c55b5111f_10 e
example : tests check_2f7c55b5111f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第八条（节选）　市、县（区）人民政府水行政、自然资源主管部门、市人民政府生态环境主管部门及其派出机构等部门应当按照国家有关规定编制本级地下水保护利用和污染防治等规划，
依指定依据办理
-/
def check_1df3539796b1_8 : Rule := ⟨.basis, "市、县（区）人民政府水行政、自然资源主管部门、市人民政府生态环境主管部门及其派出机构等部门", "按照国家有关规定", "编制本级地下水保护利用和污染防治等规划"⟩
theorem rule_1df3539796b1_8 (e : Evidence) :
    review check_1df3539796b1_8 e = .complete ↔ fulfilled check_1df3539796b1_8 e :=
  complete_iff check_1df3539796b1_8 e
example : tests check_1df3539796b1_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第十九条（节选）　产权单位应当定期检查维修，
周期办理
-/
def check_bdbdb847ecdf_19 : Rule := ⟨.period, "产权单位", "定期", "检查维修"⟩
theorem rule_bdbdb847ecdf_19 (e : Evidence) :
    review check_bdbdb847ecdf_19 e = .complete ↔ fulfilled check_bdbdb847ecdf_19 e :=
  complete_iff check_bdbdb847ecdf_19 e
example : tests check_bdbdb847ecdf_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第二十二条（节选）　使用者应当及时清理垃圾杂物，
及时办理
-/
def check_bdbdb847ecdf_22 : Rule := ⟨.time, "使用者", "及时", "清理垃圾杂物"⟩
theorem rule_bdbdb847ecdf_22 (e : Evidence) :
    review check_bdbdb847ecdf_22 e = .complete ↔ fulfilled check_bdbdb847ecdf_22 e :=
  complete_iff check_bdbdb847ecdf_22 e
example : tests check_bdbdb847ecdf_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第七条（节选）　城市中的单位和有劳动能力的公民，应当依照国家有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_5a6c76bd6ca1_7 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "依照国家有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_5a6c76bd6ca1_7 (e : Evidence) :
    review check_5a6c76bd6ca1_7 e = .complete ↔ fulfilled check_5a6c76bd6ca1_7 e :=
  complete_iff check_5a6c76bd6ca1_7 e
example : tests check_5a6c76bd6ca1_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第十六条（节选）　出现损毁、缺失或存在安全隐患的，应当及时修复、更换，
及时办理
-/
def check_36941edfa4e5_16 : Rule := ⟨.time, "出现损毁、缺失或存在安全隐患的，", "及时", "修复、更换"⟩
theorem rule_36941edfa4e5_16 (e : Evidence) :
    review check_36941edfa4e5_16 e = .complete ↔ fulfilled check_36941edfa4e5_16 e :=
  complete_iff check_36941edfa4e5_16 e
example : tests check_36941edfa4e5_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第三十六条（节选）　畜禽养殖、屠宰生产经营单位和个人应当及时对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理，
及时办理
-/
def check_6f8457095d3f_36 : Rule := ⟨.time, "畜禽养殖、屠宰生产经营单位和个人", "及时", "对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理"⟩
theorem rule_6f8457095d3f_36 (e : Evidence) :
    review check_6f8457095d3f_36 e = .complete ↔ fulfilled check_6f8457095d3f_36 e :=
  complete_iff check_6f8457095d3f_36 e
example : tests check_6f8457095d3f_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第二十三条（节选）　公共场所经营管理单位应当按照有关规定配备爱心座椅、饮水设备、轮椅、母婴室、急救设备及药品等便民设施，
依指定依据办理
-/
def check_f91168fe104d_23 : Rule := ⟨.basis, "公共场所经营管理单位", "按照有关规定", "配备爱心座椅、饮水设备、轮椅、母婴室、急救设备及药品等便民设施"⟩
theorem rule_f91168fe104d_23 (e : Evidence) :
    review check_f91168fe104d_23 e = .complete ↔ fulfilled check_f91168fe104d_23 e :=
  complete_iff check_f91168fe104d_23 e
example : tests check_f91168fe104d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第五十条（节选）　市发展改革部门应当会同有关部门加强信用服务业的监督管理，
会同办理
-/
def check_409d5a319aa2_50 : Rule := ⟨.joint, "市发展改革部门", "会同有关部门", "加强信用服务业的监督管理"⟩
theorem rule_409d5a319aa2_50 (e : Evidence) :
    review check_409d5a319aa2_50 e = .complete ↔ fulfilled check_409d5a319aa2_50 e :=
  complete_iff check_409d5a319aa2_50 e
example : tests check_409d5a319aa2_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第六十二条（节选）　法规的具体执行部门和单位也应当及时提出修改或者废止该法规的意见和建议。
及时办理
-/
def check_0c81645cd16c_62 : Rule := ⟨.time, "法规的具体执行部门和单位也", "及时", "提出修改或者废止该法规的意见和建议"⟩
theorem rule_0c81645cd16c_62 (e : Evidence) :
    review check_0c81645cd16c_62 e = .complete ↔ fulfilled check_0c81645cd16c_62 e :=
  complete_iff check_0c81645cd16c_62 e
example : tests check_0c81645cd16c_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
