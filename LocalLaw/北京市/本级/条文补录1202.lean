import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第十三条（节选）　市园林绿化部门应当会同有关部门编制有关湿地保护的标准和技术规范。
会同办理
-/
def check_89753a224609_13 : Rule := ⟨.joint, "市园林绿化部门", "会同有关部门", "编制有关湿地保护的标准和技术规范"⟩
theorem rule_89753a224609_13 (e : Evidence) :
    review check_89753a224609_13 e = .complete ↔ fulfilled check_89753a224609_13 e :=
  complete_iff check_89753a224609_13 e
example : tests check_89753a224609_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第十四条（节选）　市、区城市管理部门应当会同有关部门建立燃气供应和需求状况的监测、预测和预警机制，
会同办理
-/
def check_5f15951357a5_14 : Rule := ⟨.joint, "市、区城市管理部门", "会同有关部门", "建立燃气供应和需求状况的监测、预测和预警机制"⟩
theorem rule_5f15951357a5_14 (e : Evidence) :
    review check_5f15951357a5_14 e = .complete ↔ fulfilled check_5f15951357a5_14 e :=
  complete_iff check_5f15951357a5_14 e
example : tests check_5f15951357a5_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第二十四条（节选）　燃气供应企业销售瓶装液化石油气，应当如实记录用户基本信息以及用户持有气瓶的数量、定期检验周期和报废期限等情况。
如实提供
-/
def check_5f15951357a5_24 : Rule := ⟨.truthful, "燃气供应企业销售瓶装液化石油气，", "如实", "记录用户基本信息以及用户持有气瓶的数量、定期检验周期和报废期限等情况"⟩
theorem rule_5f15951357a5_24 (e : Evidence) :
    review check_5f15951357a5_24 e = .complete ↔ fulfilled check_5f15951357a5_24 e :=
  complete_iff check_5f15951357a5_24 e
example : tests check_5f15951357a5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第四十条（节选）　建设工程施工损坏地下管道燃气设施的，施工单位应当立即通知燃气供应企业，
立即办理
-/
def check_5f15951357a5_40 : Rule := ⟨.time, "建设工程施工损坏地下管道燃气设施的，施工单位", "立即", "通知燃气供应企业"⟩
theorem rule_5f15951357a5_40 (e : Evidence) :
    review check_5f15951357a5_40 e = .complete ↔ fulfilled check_5f15951357a5_40 e :=
  complete_iff check_5f15951357a5_40 e
example : tests check_5f15951357a5_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第五十一条（节选）　任何单位和个人发现燃气事故、事故隐患以及危害燃气设施安全的情况，应当立即向燃气供应企业或者政府有关部门报告。
立即办理
-/
def check_5f15951357a5_51 : Rule := ⟨.time, "任何单位和个人发现燃气事故、事故隐患以及危害燃气设施安全的情况，", "立即", "向燃气供应企业或者政府有关部门报告"⟩
theorem rule_5f15951357a5_51 (e : Evidence) :
    review check_5f15951357a5_51 e = .complete ↔ fulfilled check_5f15951357a5_51 e :=
  complete_iff check_5f15951357a5_51 e
example : tests check_5f15951357a5_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第五十四条（节选）　燃气供应企业自行关停或者受到责令停产停业、吊销燃气经营许可证的处罚的，市、区城市管理部门应当会同应急管理、市场监督管理、城市管理综合执法等部门指导、督促燃气供应企业做好燃气及相关设施、设备的安全处置工作，
会同办理
-/
def check_5f15951357a5_54 : Rule := ⟨.joint, "燃气供应企业自行关停或者受到责令停产停业、吊销燃气经营许可证的处罚的，市、区城市管理部门", "会同应急管理、市场监督管理、城市管理综合执法等部门", "指导、督促燃气供应企业做好燃气及相关设施、设备的安全处置工作"⟩
theorem rule_5f15951357a5_54 (e : Evidence) :
    review check_5f15951357a5_54 e = .complete ↔ fulfilled check_5f15951357a5_54 e :=
  complete_iff check_5f15951357a5_54 e
example : tests check_5f15951357a5_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第六十七条（节选）　专业评估机构应当按照本市相关规定提供专业服务，
依指定依据办理
-/
def check_f6387d871123_67 : Rule := ⟨.basis, "专业评估机构", "按照本市相关规定", "提供专业服务"⟩
theorem rule_f6387d871123_67 (e : Evidence) :
    review check_f6387d871123_67 e = .complete ↔ fulfilled check_f6387d871123_67 e :=
  complete_iff check_f6387d871123_67 e
example : tests check_f6387d871123_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十七条（节选）　专业运营单位应当及时采取措施，
及时办理
-/
def check_f6387d871123_87 : Rule := ⟨.time, "专业运营单位", "及时", "采取措施"⟩
theorem rule_f6387d871123_87 (e : Evidence) :
    review check_f6387d871123_87 e = .complete ↔ fulfilled check_f6387d871123_87 e :=
  complete_iff check_f6387d871123_87 e
example : tests check_f6387d871123_87 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十九条（节选）　建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关业主应当及时采取修缮以及其他消除危险的安全治理措施。
及时办理
-/
def check_f6387d871123_89 : Rule := ⟨.time, "建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关业主", "及时", "采取修缮以及其他消除危险的安全治理措施"⟩
theorem rule_f6387d871123_89 (e : Evidence) :
    review check_f6387d871123_89 e = .complete ↔ fulfilled check_f6387d871123_89 e :=
  complete_iff check_f6387d871123_89 e
example : tests check_f6387d871123_89 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第七条（节选）　献血者应当如实提供与献血相关的个人信息以及健康状况。
如实提供
-/
def check_04091771d681_7 : Rule := ⟨.truthful, "献血者", "如实", "提供与献血相关的个人信息以及健康状况"⟩
theorem rule_04091771d681_7 (e : Evidence) :
    review check_04091771d681_7 e = .complete ↔ fulfilled check_04091771d681_7 e :=
  complete_iff check_04091771d681_7 e
example : tests check_04091771d681_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第十条（节选）　市规划和自然资源部门应当会同政府有关部门对土地、土壤、矿产、水流、湿地、森林、野生动植物等自然资源的数量、质量、分布、权属、保护、开发利用状况开展调查监测评价，
会同办理
-/
def check_3c0366df0d92_10 : Rule := ⟨.joint, "市规划和自然资源部门", "会同政府有关部门", "对土地、土壤、矿产、水流、湿地、森林、野生动植物等自然资源的数量、质量、分布、权属、保护、开发利用状况开展调查监测评价"⟩
theorem rule_3c0366df0d92_10 (e : Evidence) :
    review check_3c0366df0d92_10 e = .complete ↔ fulfilled check_3c0366df0d92_10 e :=
  complete_iff check_3c0366df0d92_10 e
example : tests check_3c0366df0d92_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第十六条（节选）　规划和自然资源部门应当会同城市管理、生态环境等有关部门编制生活垃圾处理设施规划管理技术标准，
会同办理
-/
def check_1cbc7a1b3f49_16 : Rule := ⟨.joint, "规划和自然资源部门", "会同城市管理、生态环境等有关部门", "编制生活垃圾处理设施规划管理技术标准"⟩
theorem rule_1cbc7a1b3f49_16 (e : Evidence) :
    review check_1cbc7a1b3f49_16 e = .complete ↔ fulfilled check_1cbc7a1b3f49_16 e :=
  complete_iff check_1cbc7a1b3f49_16 e
example : tests check_1cbc7a1b3f49_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第三十一条（节选）　市城市管理部门应当会同有关部门制定并公布可回收物目录，
会同办理
-/
def check_1cbc7a1b3f49_31 : Rule := ⟨.joint, "市城市管理部门", "会同有关部门", "制定并公布可回收物目录"⟩
theorem rule_1cbc7a1b3f49_31 (e : Evidence) :
    review check_1cbc7a1b3f49_31 e = .complete ↔ fulfilled check_1cbc7a1b3f49_31 e :=
  complete_iff check_1cbc7a1b3f49_31 e
example : tests check_1cbc7a1b3f49_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第三十三条（节选）　市城市管理部门应当会同有关部门根据有利于减量化、资源化和便于识别、便于分类投放的原则，
会同办理
-/
def check_1cbc7a1b3f49_33 : Rule := ⟨.joint, "市城市管理部门", "会同有关部门", "根据有利于减量化、资源化和便于识别、便于分类投放的原则"⟩
theorem rule_1cbc7a1b3f49_33 (e : Evidence) :
    review check_1cbc7a1b3f49_33 e = .complete ↔ fulfilled check_1cbc7a1b3f49_33 e :=
  complete_iff check_1cbc7a1b3f49_33 e
example : tests check_1cbc7a1b3f49_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第三十八条（节选）　街道办事处和乡镇人民政府应当及时将数据汇总录入生活垃圾管理信息系统。
及时办理
-/
def check_1cbc7a1b3f49_38 : Rule := ⟨.time, "街道办事处和乡镇人民政府", "及时", "将数据汇总录入生活垃圾管理信息系统"⟩
theorem rule_1cbc7a1b3f49_38 (e : Evidence) :
    review check_1cbc7a1b3f49_38 e = .complete ↔ fulfilled check_1cbc7a1b3f49_38 e :=
  complete_iff check_1cbc7a1b3f49_38 e
example : tests check_1cbc7a1b3f49_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第四十八条（节选）　达到一定规模并具备就地处理条件的，应当按照本市有关规定建设符合标准的厨余垃圾就地处理设施，
依指定依据办理
-/
def check_1cbc7a1b3f49_48 : Rule := ⟨.basis, "达到一定规模并具备就地处理条件的，", "按照本市有关规定", "建设符合标准的厨余垃圾就地处理设施"⟩
theorem rule_1cbc7a1b3f49_48 (e : Evidence) :
    review check_1cbc7a1b3f49_48 e = .complete ↔ fulfilled check_1cbc7a1b3f49_48 e :=
  complete_iff check_1cbc7a1b3f49_48 e
example : tests check_1cbc7a1b3f49_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第五十六条（节选）　城市管理部门应当会同生态环境等有关部门对厨余垃圾就地处理设施建设、运行和环境保护等情况进行监督管理。
会同办理
-/
def check_1cbc7a1b3f49_56 : Rule := ⟨.joint, "城市管理部门", "会同生态环境等有关部门", "对厨余垃圾就地处理设施建设、运行和环境保护等情况进行监督管理"⟩
theorem rule_1cbc7a1b3f49_56 (e : Evidence) :
    review check_1cbc7a1b3f49_56 e = .complete ↔ fulfilled check_1cbc7a1b3f49_56 e :=
  complete_iff check_1cbc7a1b3f49_56 e
example : tests check_1cbc7a1b3f49_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二十二条（节选）　矿山企业应当按照有关规定进行地质测量，
依指定依据办理
-/
def check_d3a0e77d33e0_22 : Rule := ⟨.basis, "矿山企业", "按照有关规定", "进行地质测量"⟩
theorem rule_d3a0e77d33e0_22 (e : Evidence) :
    review check_d3a0e77d33e0_22 e = .complete ↔ fulfilled check_d3a0e77d33e0_22 e :=
  complete_iff check_d3a0e77d33e0_22 e
example : tests check_d3a0e77d33e0_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二十三条（节选）　开采矿产资源造成地质环境破坏或者引发地质灾害的，应当及时向当地地质矿产行政主管部门和有关主管部门报告，
及时办理
-/
def check_d3a0e77d33e0_23 : Rule := ⟨.time, "开采矿产资源造成地质环境破坏或者引发地质灾害的，", "及时", "向当地地质矿产行政主管部门和有关主管部门报告"⟩
theorem rule_d3a0e77d33e0_23 (e : Evidence) :
    review check_d3a0e77d33e0_23 e = .complete ↔ fulfilled check_d3a0e77d33e0_23 e :=
  complete_iff check_d3a0e77d33e0_23 e
example : tests check_d3a0e77d33e0_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第十一条（节选）　市农业农村、园林绿化部门应当会同有关部门按照国家要求，
会同办理
-/
def check_ea7d5f1b9db0_11 : Rule := ⟨.joint, "市农业农村、园林绿化部门", "会同有关部门", "按照国家要求"⟩
theorem rule_ea7d5f1b9db0_11 (e : Evidence) :
    review check_ea7d5f1b9db0_11 e = .complete ↔ fulfilled check_ea7d5f1b9db0_11 e :=
  complete_iff check_ea7d5f1b9db0_11 e
example : tests check_ea7d5f1b9db0_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第二十二条（节选）　市农业农村、园林绿化部门应当会同有关部门制定并组织实施育种高精尖创新攻关计划，
会同办理
-/
def check_ea7d5f1b9db0_22 : Rule := ⟨.joint, "市农业农村、园林绿化部门", "会同有关部门", "制定并组织实施育种高精尖创新攻关计划"⟩
theorem rule_ea7d5f1b9db0_22 (e : Evidence) :
    review check_ea7d5f1b9db0_22 e = .complete ↔ fulfilled check_ea7d5f1b9db0_22 e :=
  complete_iff check_ea7d5f1b9db0_22 e
example : tests check_ea7d5f1b9db0_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第二十七条（节选）　列入国家非主要农作物登记目录的品种在推广前应当依照国家有关规定办理登记；
依指定依据办理
-/
def check_ea7d5f1b9db0_27 : Rule := ⟨.basis, "列入国家非主要农作物登记目录的品种在推广前", "依照国家有关规定", "办理登记"⟩
theorem rule_ea7d5f1b9db0_27 (e : Evidence) :
    review check_ea7d5f1b9db0_27 e = .complete ↔ fulfilled check_ea7d5f1b9db0_27 e :=
  complete_iff check_ea7d5f1b9db0_27 e
example : tests check_ea7d5f1b9db0_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第四十八条（节选）　农业农村、园林绿化部门应当会同有关部门建立健全种子生产经营信用管理制度，
会同办理
-/
def check_ea7d5f1b9db0_48 : Rule := ⟨.joint, "农业农村、园林绿化部门", "会同有关部门", "建立健全种子生产经营信用管理制度"⟩
theorem rule_ea7d5f1b9db0_48 (e : Evidence) :
    review check_ea7d5f1b9db0_48 e = .complete ↔ fulfilled check_ea7d5f1b9db0_48 e :=
  complete_iff check_ea7d5f1b9db0_48 e
example : tests check_ea7d5f1b9db0_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第六条（节选）　本市行政区域内的机关、企业事业单位、社会组织和个人应当按照国家和本市的有关规定落实自身责任，
依指定依据办理
-/
def check_d0d3c410d074_6 : Rule := ⟨.basis, "本市行政区域内的机关、企业事业单位、社会组织和个人", "按照国家和本市的有关规定", "落实自身责任"⟩
theorem rule_d0d3c410d074_6 (e : Evidence) :
    review check_d0d3c410d074_6 e = .complete ↔ fulfilled check_d0d3c410d074_6 e :=
  complete_iff check_d0d3c410d074_6 e
example : tests check_d0d3c410d074_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第二十二条（节选）　市、区卫生健康部门应当会同有关部门建立多层级、广覆盖的突发公共卫生事件应急处置、医疗救援、心理危机干预等队伍，
会同办理
-/
def check_d0d3c410d074_22 : Rule := ⟨.joint, "市、区卫生健康部门", "会同有关部门", "建立多层级、广覆盖的突发公共卫生事件应急处置、医疗救援、心理危机干预等队伍"⟩
theorem rule_d0d3c410d074_22 (e : Evidence) :
    review check_d0d3c410d074_22 e = .complete ↔ fulfilled check_d0d3c410d074_22 e :=
  complete_iff check_d0d3c410d074_22 e
example : tests check_d0d3c410d074_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第二十八条（节选）　市、区卫生健康部门收到突发公共卫生事件监测分析报告、信息报告、通报、社会报告后，应当立即组织专业机构和专家开展现场调查确证、先期处置，
立即办理
-/
def check_d0d3c410d074_28 : Rule := ⟨.time, "市、区卫生健康部门收到突发公共卫生事件监测分析报告、信息报告、通报、社会报告后，", "立即", "组织专业机构和专家开展现场调查确证、先期处置"⟩
theorem rule_d0d3c410d074_28 (e : Evidence) :
    review check_d0d3c410d074_28 e = .complete ↔ fulfilled check_d0d3c410d074_28 e :=
  complete_iff check_d0d3c410d074_28 e
example : tests check_d0d3c410d074_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第四十三条（节选）　医疗或者教学机构需要精神疾病患者参与医学教学、科研或者接受新药、新治疗方法的临床试验的，应当书面告知本人或者其监护人、近亲属教学、科研和试验的目的、方法以及可能产生的后果，
书面方式
-/
def check_20a816d10e6c_43 : Rule := ⟨.written, "医疗或者教学机构需要精神疾病患者参与医学教学、科研或者接受新药、新治疗方法的临床试验的，", "书面", "告知本人或者其监护人、近亲属教学、科研和试验的目的、方法以及可能产生的后果"⟩
theorem rule_20a816d10e6c_43 (e : Evidence) :
    review check_20a816d10e6c_43 e = .complete ↔ fulfilled check_20a816d10e6c_43 e :=
  complete_iff check_20a816d10e6c_43 e
example : tests check_20a816d10e6c_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二十九条（节选）　有关单位应当及时向平台提供本部门、本行业、本领域的统计资料。
及时办理
-/
def check_a87a2afb3323_29 : Rule := ⟨.time, "有关单位", "及时", "向平台提供本部门、本行业、本领域的统计资料"⟩
theorem rule_a87a2afb3323_29 (e : Evidence) :
    review check_a87a2afb3323_29 e = .complete ↔ fulfilled check_a87a2afb3323_29 e :=
  complete_iff check_a87a2afb3323_29 e
example : tests check_a87a2afb3323_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十七条（节选）　经规划自然资源部门确定为闲置土地的，土地使用权人应当按照有关规定进行临时绿化，
依指定依据办理
-/
def check_0073d439641f_27 : Rule := ⟨.basis, "经规划自然资源部门确定为闲置土地的，土地使用权人", "按照有关规定", "进行临时绿化"⟩
theorem rule_0073d439641f_27 (e : Evidence) :
    review check_0073d439641f_27 e = .complete ↔ fulfilled check_0073d439641f_27 e :=
  complete_iff check_0073d439641f_27 e
example : tests check_0073d439641f_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三十一条（节选）　本市行政区域内的单位和有劳动能力的适龄公民，应当按照有关规定履行植树义务。
依指定依据办理
-/
def check_0073d439641f_31 : Rule := ⟨.basis, "本市行政区域内的单位和有劳动能力的适龄公民，", "按照有关规定", "履行植树义务"⟩
theorem rule_0073d439641f_31 (e : Evidence) :
    review check_0073d439641f_31 e = .complete ↔ fulfilled check_0073d439641f_31 e :=
  complete_iff check_0073d439641f_31 e
example : tests check_0073d439641f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第二十四条（节选）　各单位应当依照有关规定参加医疗保险，
依指定依据办理
-/
def check_e5aafec255f5_24 : Rule := ⟨.basis, "各单位", "依照有关规定", "参加医疗保险"⟩
theorem rule_e5aafec255f5_24 (e : Evidence) :
    review check_e5aafec255f5_24 e = .complete ↔ fulfilled check_e5aafec255f5_24 e :=
  complete_iff check_e5aafec255f5_24 e
example : tests check_e5aafec255f5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十九条（节选）　市人民政府统筹建设全市统一的自动驾驶汽车服务管理平台，自动驾驶汽车相关企业应当按照国家和本市有关规定向平台上传车辆运行数据。
依指定依据办理
-/
def check_ef82b6b0f7fb_19 : Rule := ⟨.basis, "市人民政府统筹建设全市统一的自动驾驶汽车服务管理平台，自动驾驶汽车相关企业", "按照国家和本市有关规定", "向平台上传车辆运行数据"⟩
theorem rule_ef82b6b0f7fb_19 (e : Evidence) :
    review check_ef82b6b0f7fb_19 e = .complete ↔ fulfilled check_ef82b6b0f7fb_19 e :=
  complete_iff check_ef82b6b0f7fb_19 e
example : tests check_ef82b6b0f7fb_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第三十九条（节选）　在发生或者可能发生涉及国家安全、用户个人信息的数据泄露、损毁、丢失等情况时，相关企业应当立即采取补救、处置措施，
立即办理
-/
def check_ef82b6b0f7fb_39 : Rule := ⟨.time, "在发生或者可能发生涉及国家安全、用户个人信息的数据泄露、损毁、丢失等情况时，相关企业", "立即", "采取补救、处置措施"⟩
theorem rule_ef82b6b0f7fb_39 (e : Evidence) :
    review check_ef82b6b0f7fb_39 e = .complete ↔ fulfilled check_ef82b6b0f7fb_39 e :=
  complete_iff check_ef82b6b0f7fb_39 e
example : tests check_ef82b6b0f7fb_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第十条（节选）　市水务部门应当会同发展改革、规划自然资源等部门根据气候状况、水资源条件等，
会同办理
-/
def check_a06122e15e49_10 : Rule := ⟨.joint, "市水务部门", "会同发展改革、规划自然资源等部门", "根据气候状况、水资源条件等"⟩
theorem rule_a06122e15e49_10 (e : Evidence) :
    review check_a06122e15e49_10 e = .complete ↔ fulfilled check_a06122e15e49_10 e :=
  complete_iff check_a06122e15e49_10 e
example : tests check_a06122e15e49_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第二十一条（节选）　供水单位应当按照国家和本市有关规定对供水管网进行巡护、检查、维修、管理，
依指定依据办理
-/
def check_a06122e15e49_21 : Rule := ⟨.basis, "供水单位", "按照国家和本市有关规定", "对供水管网进行巡护、检查、维修、管理"⟩
theorem rule_a06122e15e49_21 (e : Evidence) :
    review check_a06122e15e49_21 e = .complete ↔ fulfilled check_a06122e15e49_21 e :=
  complete_iff check_a06122e15e49_21 e
example : tests check_a06122e15e49_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第二十八条（节选）　居民生活用水确需变更为非居民用水的，居民用水户应当及时向供水单位报告，
及时办理
-/
def check_a06122e15e49_28 : Rule := ⟨.time, "居民生活用水确需变更为非居民用水的，居民用水户", "及时", "向供水单位报告"⟩
theorem rule_a06122e15e49_28 (e : Evidence) :
    review check_a06122e15e49_28 e = .complete ↔ fulfilled check_a06122e15e49_28 e :=
  complete_iff check_a06122e15e49_28 e
example : tests check_a06122e15e49_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第三十一条（节选）　非居民用水户应当按照国家和本市有关规定开展水平衡测试或者用水分析，
依指定依据办理
-/
def check_a06122e15e49_31 : Rule := ⟨.basis, "非居民用水户", "按照国家和本市有关规定", "开展水平衡测试或者用水分析"⟩
theorem rule_a06122e15e49_31 (e : Evidence) :
    review check_a06122e15e49_31 e = .complete ↔ fulfilled check_a06122e15e49_31 e :=
  complete_iff check_a06122e15e49_31 e
example : tests check_a06122e15e49_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十四条（节选）　街道办事处应当及时了解掌握辖区日常性服务管理的基础数据信息，
及时办理
-/
def check_bb64a57ec8c1_24 : Rule := ⟨.time, "街道办事处", "及时", "了解掌握辖区日常性服务管理的基础数据信息"⟩
theorem rule_bb64a57ec8c1_24 (e : Evidence) :
    review check_bb64a57ec8c1_24 e = .complete ↔ fulfilled check_bb64a57ec8c1_24 e :=
  complete_iff check_bb64a57ec8c1_24 e
example : tests check_bb64a57ec8c1_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第八条（节选）　区民政部门接到组织或者个人关于见义勇为情况的反映或者申请，应当及时组织核实、确认。
及时办理
-/
def check_3a47361a5cba_8 : Rule := ⟨.time, "区民政部门接到组织或者个人关于见义勇为情况的反映或者申请，", "及时", "组织核实、确认"⟩
theorem rule_3a47361a5cba_8 (e : Evidence) :
    review check_3a47361a5cba_8 e = .complete ↔ fulfilled check_3a47361a5cba_8 e :=
  complete_iff check_3a47361a5cba_8 e
example : tests check_3a47361a5cba_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第十一条（节选）　公民对见义勇为要给予支持和帮助，对见义勇为负伤人员要及时送往医疗机构，医疗机构应当及时组织救治。
及时办理
-/
def check_3a47361a5cba_11 : Rule := ⟨.time, "公民对见义勇为要给予支持和帮助，对见义勇为负伤人员要及时送往医疗机构，医疗机构", "及时", "组织救治"⟩
theorem rule_3a47361a5cba_11 (e : Evidence) :
    review check_3a47361a5cba_11 e = .complete ↔ fulfilled check_3a47361a5cba_11 e :=
  complete_iff check_3a47361a5cba_11 e
example : tests check_3a47361a5cba_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第四十七条（节选）　市交通行政主管部门、公安机关、轨道交通网络管理机构或者运营单位应当按照有关规定组织开展应急演练。
依指定依据办理
-/
def check_74c873796ae2_47 : Rule := ⟨.basis, "市交通行政主管部门、公安机关、轨道交通网络管理机构或者运营单位", "按照有关规定", "组织开展应急演练"⟩
theorem rule_74c873796ae2_47 (e : Evidence) :
    review check_74c873796ae2_47 e = .complete ↔ fulfilled check_74c873796ae2_47 e :=
  complete_iff check_74c873796ae2_47 e
example : tests check_74c873796ae2_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第五十条（节选）　轨道交通运营突发事件发生后，轨道交通网络管理机构、运营单位应当立即通过多种方式准确地向公众发布运营信息，
立即办理
-/
def check_74c873796ae2_50 : Rule := ⟨.time, "轨道交通运营突发事件发生后，轨道交通网络管理机构、运营单位", "立即", "通过多种方式准确地向公众发布运营信息"⟩
theorem rule_74c873796ae2_50 (e : Evidence) :
    review check_74c873796ae2_50 e = .complete ↔ fulfilled check_74c873796ae2_50 e :=
  complete_iff check_74c873796ae2_50 e
example : tests check_74c873796ae2_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第五十一条（节选）　轨道交通运营中发生人身伤害事件时，运营单位应当及时抢救人员，
及时办理
-/
def check_74c873796ae2_51 : Rule := ⟨.time, "轨道交通运营中发生人身伤害事件时，运营单位", "及时", "抢救人员"⟩
theorem rule_74c873796ae2_51 (e : Evidence) :
    review check_74c873796ae2_51 e = .complete ↔ fulfilled check_74c873796ae2_51 e :=
  complete_iff check_74c873796ae2_51 e
example : tests check_74c873796ae2_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第三十二条（节选）　市野生动物主管部门应当会同财政部门制定罚没野生动物及其制品处置办法。
会同办理
-/
def check_57c160480a31_32 : Rule := ⟨.joint, "市野生动物主管部门", "会同财政部门", "制定罚没野生动物及其制品处置办法"⟩
theorem rule_57c160480a31_32 (e : Evidence) :
    review check_57c160480a31_32 e = .complete ↔ fulfilled check_57c160480a31_32 e :=
  complete_iff check_57c160480a31_32 e
example : tests check_57c160480a31_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第二十一条（节选）　市文物部门应当会同市规划和自然资源、住房城乡建设、财政等部门制定临时使用土地补偿办法，
会同办理
-/
def check_d89de885c8e2_21 : Rule := ⟨.joint, "市文物部门", "会同市规划和自然资源、住房城乡建设、财政等部门", "制定临时使用土地补偿办法"⟩
theorem rule_d89de885c8e2_21 (e : Evidence) :
    review check_d89de885c8e2_21 e = .complete ↔ fulfilled check_d89de885c8e2_21 e :=
  complete_iff check_d89de885c8e2_21 e
example : tests check_d89de885c8e2_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第二十一条（节选）　院前医疗急救机构的急救人员应当及时接听派车电话，
及时办理
-/
def check_07bdbb0617bb_21 : Rule := ⟨.time, "院前医疗急救机构的急救人员", "及时", "接听派车电话"⟩
theorem rule_07bdbb0617bb_21 (e : Evidence) :
    review check_07bdbb0617bb_21 e = .complete ↔ fulfilled check_07bdbb0617bb_21 e :=
  complete_iff check_07bdbb0617bb_21 e
example : tests check_07bdbb0617bb_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第八条（节选）　市市场监督管理部门会同公安机关交通管理、生态环境、经济和信息化等部门编制或者委托相关行业协会组织编制电动自行车产品目录，应当及时将符合国家标准并取得强制性产品认证的电动自行车纳入产品目录，
及时办理
-/
def check_3b6d4c5db074_8 : Rule := ⟨.time, "市市场监督管理部门会同公安机关交通管理、生态环境、经济和信息化等部门编制或者委托相关行业协会组织编制电动自行车产品目录，", "及时", "将符合国家标准并取得强制性产品认证的电动自行车纳入产品目录"⟩
theorem rule_3b6d4c5db074_8 (e : Evidence) :
    review check_3b6d4c5db074_8 e = .complete ↔ fulfilled check_3b6d4c5db074_8 e :=
  complete_iff check_3b6d4c5db074_8 e
example : tests check_3b6d4c5db074_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
