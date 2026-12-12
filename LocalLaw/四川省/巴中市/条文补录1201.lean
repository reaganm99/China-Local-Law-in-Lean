import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二十八条（节选）　利用乡村公共区域组织或者举办红白喜事、乡村节会、商业促销、文艺演出、体育竞赛等活动，活动组织者或者举办者应当及时清扫活动场地，
及时办理
-/
def check_d3b3ec594ca7_28 : Rule := ⟨.time, "利用乡村公共区域组织或者举办红白喜事、乡村节会、商业促销、文艺演出、体育竞赛等活动，活动组织者或者举办者", "及时", "清扫活动场地"⟩
theorem rule_d3b3ec594ca7_28 (e : Evidence) :
    review check_d3b3ec594ca7_28 e = .complete ↔ fulfilled check_d3b3ec594ca7_28 e :=
  complete_iff check_d3b3ec594ca7_28 e
example : tests check_d3b3ec594ca7_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六十一条（节选）　经省人民代表大会常务委员会批准的地方性法规，常务委员会应当及时在巴中市人民代表大会常务委员会公报、巴中人大网和巴中日报上发布公告予以公布。
及时办理
-/
def check_a86a5b2b49ea_61 : Rule := ⟨.time, "经省人民代表大会常务委员会批准的地方性法规，常务委员会", "及时", "在巴中市人民代表大会常务委员会公报、巴中人大网和巴中日报上发布公告予以公布"⟩
theorem rule_a86a5b2b49ea_61 (e : Evidence) :
    review check_a86a5b2b49ea_61 e = .complete ↔ fulfilled check_a86a5b2b49ea_61 e :=
  complete_iff check_a86a5b2b49ea_61 e
example : tests check_a86a5b2b49ea_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第七条（节选）　污水处理主管部门、生态环境主管部门和其他有关部门应当及时受理、核实、查处，
及时办理
-/
def check_fde7b61664bb_7 : Rule := ⟨.time, "污水处理主管部门、生态环境主管部门和其他有关部门", "及时", "受理、核实、查处"⟩
theorem rule_fde7b61664bb_7 (e : Evidence) :
    review check_fde7b61664bb_7 e = .complete ↔ fulfilled check_fde7b61664bb_7 e :=
  complete_iff check_fde7b61664bb_7 e
example : tests check_fde7b61664bb_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第二十五条（节选）　公共污水管网维护单位应当定期检查污水管网以及相关设施的老化、损坏、渗漏、腐蚀、淤堵和占压、非法接入等情况，
周期办理
-/
def check_fde7b61664bb_25 : Rule := ⟨.period, "公共污水管网维护单位", "定期", "检查污水管网以及相关设施的老化、损坏、渗漏、腐蚀、淤堵和占压、非法接入等情况"⟩
theorem rule_fde7b61664bb_25 (e : Evidence) :
    review check_fde7b61664bb_25 e = .complete ↔ fulfilled check_fde7b61664bb_25 e :=
  complete_iff check_fde7b61664bb_25 e
example : tests check_fde7b61664bb_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第三十六条（节选）　城市、县城、乡镇、工业集聚区污水集中处理设施维护运营单位应当依照法律法规和相关规定公开污水处理信息，
依指定依据办理
-/
def check_fde7b61664bb_36 : Rule := ⟨.basis, "城市、县城、乡镇、工业集聚区污水集中处理设施维护运营单位", "依照法律法规和相关规定", "公开污水处理信息"⟩
theorem rule_fde7b61664bb_36 (e : Evidence) :
    review check_fde7b61664bb_36 e = .complete ↔ fulfilled check_fde7b61664bb_36 e :=
  complete_iff check_fde7b61664bb_36 e
example : tests check_fde7b61664bb_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四十二条（节选）　公共汽车、出租汽车、邮政、送餐、快递以及其他交通运输物流企业，应当定期开展交通安全隐患排查，
周期办理
-/
def check_489506208185_42 : Rule := ⟨.period, "公共汽车、出租汽车、邮政、送餐、快递以及其他交通运输物流企业，", "定期", "开展交通安全隐患排查"⟩
theorem rule_489506208185_42 (e : Evidence) :
    review check_489506208185_42 e = .complete ↔ fulfilled check_489506208185_42 e :=
  complete_iff check_489506208185_42 e
example : tests check_489506208185_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第三十二条（节选）　工业生产企业在物料堆存、传输、装卸等环节，应当按照法律法规和其他规定采取密闭、围挡、遮盖、清扫、洒水等防尘措施，
依指定依据办理
-/
def check_8e7a61b3b04c_32 : Rule := ⟨.basis, "工业生产企业在物料堆存、传输、装卸等环节，", "按照法律法规和其他规定", "采取密闭、围挡、遮盖、清扫、洒水等防尘措施"⟩
theorem rule_8e7a61b3b04c_32 (e : Evidence) :
    review check_8e7a61b3b04c_32 e = .complete ↔ fulfilled check_8e7a61b3b04c_32 e :=
  complete_iff check_8e7a61b3b04c_32 e
example : tests check_8e7a61b3b04c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第二十三条（节选）　市、县级人民政府文物行政主管部门应当定期会同自然资源和规划、生态环境、气象、林业、水利等行政主管部门，
周期办理
-/
def check_8a715ae5fc2c_23 : Rule := ⟨.period, "市、县级人民政府文物行政主管部门", "定期", "会同自然资源和规划、生态环境、气象、林业、水利等行政主管部门"⟩
theorem rule_8a715ae5fc2c_23 (e : Evidence) :
    review check_8a715ae5fc2c_23 e = .complete ↔ fulfilled check_8a715ae5fc2c_23 e :=
  complete_iff check_8a715ae5fc2c_23 e
example : tests check_8a715ae5fc2c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第二十四条（节选）　发生地质灾害或者存在地质灾害隐患危及石窟或其环境安全的，市、县级人民政府自然资源和规划主管部门应当及时会同文物行政主管部门和应急管理行政部门进行地质灾害勘查，
及时办理
-/
def check_8a715ae5fc2c_24 : Rule := ⟨.time, "发生地质灾害或者存在地质灾害隐患危及石窟或其环境安全的，市、县级人民政府自然资源和规划主管部门", "及时", "会同文物行政主管部门和应急管理行政部门进行地质灾害勘查"⟩
theorem rule_8a715ae5fc2c_24 (e : Evidence) :
    review check_8a715ae5fc2c_24 e = .complete ↔ fulfilled check_8a715ae5fc2c_24 e :=
  complete_iff check_8a715ae5fc2c_24 e
example : tests check_8a715ae5fc2c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第十条（节选）　市、县级人民政府文物行政主管部门应当会同财政部门制定红军文物保护专项资金管理办法，
会同办理
-/
def check_05d6aa0fa83f_10 : Rule := ⟨.joint, "市、县级人民政府文物行政主管部门", "会同财政部门", "制定红军文物保护专项资金管理办法"⟩
theorem rule_05d6aa0fa83f_10 (e : Evidence) :
    review check_05d6aa0fa83f_10 e = .complete ↔ fulfilled check_05d6aa0fa83f_10 e :=
  complete_iff check_05d6aa0fa83f_10 e
example : tests check_05d6aa0fa83f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第二十二条（节选）　市、县级人民政府文物行政主管部门应当每年向红军文物保护单位的保护管理责任人发出保护通知书，
逐年办理
-/
def check_05d6aa0fa83f_22 : Rule := ⟨.period, "市、县级人民政府文物行政主管部门", "每年", "向红军文物保护单位的保护管理责任人发出保护通知书"⟩
theorem rule_05d6aa0fa83f_22 (e : Evidence) :
    review check_05d6aa0fa83f_22 e = .complete ↔ fulfilled check_05d6aa0fa83f_22 e :=
  complete_iff check_05d6aa0fa83f_22 e
example : tests check_05d6aa0fa83f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十四条（节选）　博物馆、纪念馆、陈列馆和其他收藏红军文物的单位应当按照国家有关规定配备防盗、防火、防腐蚀、防自然损坏等保护设施，
依指定依据办理
-/
def check_05d6aa0fa83f_34 : Rule := ⟨.basis, "博物馆、纪念馆、陈列馆和其他收藏红军文物的单位", "按照国家有关规定", "配备防盗、防火、防腐蚀、防自然损坏等保护设施"⟩
theorem rule_05d6aa0fa83f_34 (e : Evidence) :
    review check_05d6aa0fa83f_34 e = .complete ↔ fulfilled check_05d6aa0fa83f_34 e :=
  complete_iff check_05d6aa0fa83f_34 e
example : tests check_05d6aa0fa83f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
