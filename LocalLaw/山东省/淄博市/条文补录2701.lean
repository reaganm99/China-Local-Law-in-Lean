import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第十八条（节选）　绿道网络应当与公交、步行、自行车交通系统相衔接，
衔接关系核对
-/
def check_4e77e667146b_18 : Rule := ⟨"绿道网络", .relation, "与", "公交、步行、自行车交通系统", "相衔接"⟩
theorem rule_4e77e667146b_18 (e : Evidence) :
    review check_4e77e667146b_18 e = .met ↔ fulfilled check_4e77e667146b_18 e :=
  met_iff check_4e77e667146b_18 e
example : tests check_4e77e667146b_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第六条（节选）　公共汽车客运的发展应当与经济发展、城市建设、环境保护和人民生活水平相适应，
适应关系核对
-/
def check_84ff438e164a_6 : Rule := ⟨"公共汽车客运的发展", .relation, "与", "经济发展、城市建设、环境保护和人民生活水平", "相适应"⟩
theorem rule_84ff438e164a_6 (e : Evidence) :
    review check_84ff438e164a_6 e = .met ↔ fulfilled check_84ff438e164a_6 e :=
  met_iff check_84ff438e164a_6 e
example : tests check_84ff438e164a_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第二十二条（节选）　监理单位应当依照法律、法规以及国家和地方有关技术规范、设计文件和监理规范的要求，对地下管线建设工程实施监理，
遵照依据核对
-/
def check_c7fd25d443ef_22 : Rule := ⟨"监理单位", .source, "依照", "法律、法规以及国家和地方有关技术规范、设计文件和监理规范的要求", "对地下管线建设工程实施监理"⟩
theorem rule_c7fd25d443ef_22 (e : Evidence) :
    review check_c7fd25d443ef_22 e = .met ↔ fulfilled check_c7fd25d443ef_22 e :=
  met_iff check_c7fd25d443ef_22 e
example : tests check_c7fd25d443ef_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第六条（节选）　市、县人民政府应当根据城市发展需要编制城市发展战略规划，用以指导国民经济和社会发展规划、城市总体规划、土地利用总体规划、生态保护和建设规划以及各类专项规划的编制。
遵照依据核对
-/
def check_06f1855bafa6_6 : Rule := ⟨"市、县人民政府", .source, "根据", "城市发展需要编制城市发展战略规划", "用以指导国民经济和社会发展规划、城市总体规划、土地利用总体规划、生态保护和建设规划以及各类专项规划的编制"⟩
theorem rule_06f1855bafa6_6 (e : Evidence) :
    review check_06f1855bafa6_6 e = .met ↔ fulfilled check_06f1855bafa6_6 e :=
  met_iff check_06f1855bafa6_6 e
example : tests check_06f1855bafa6_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第二十二条（节选）　市、区（县）、乡（镇）人民政府应当按照土地利用总体规划，有计划地组织群众开垦宜农荒地，
遵照依据核对
-/
def check_ec16154cc421_22 : Rule := ⟨"市、区（县）、乡（镇）人民政府", .source, "按照", "土地利用总体规划", "有计划地组织群众开垦宜农荒地"⟩
theorem rule_ec16154cc421_22 (e : Evidence) :
    review check_ec16154cc421_22 e = .met ↔ fulfilled check_ec16154cc421_22 e :=
  met_iff check_ec16154cc421_22 e
example : tests check_ec16154cc421_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第三十三条（节选）　生活垃圾分类收集容器应当按照相关标准设置。
遵照依据核对
-/
def check_a8d377d02356_33 : Rule := ⟨"生活垃圾分类收集容器", .source, "按照", "相关标准", "设置"⟩
theorem rule_a8d377d02356_33 (e : Evidence) :
    review check_a8d377d02356_33 e = .met ↔ fulfilled check_a8d377d02356_33 e :=
  met_iff check_a8d377d02356_33 e
example : tests check_a8d377d02356_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第九条（节选）　住房城乡建设部门应当依据专项规划组织编制年度建设项目计划，报同级人民政府批准后实施。
遵照依据核对
-/
def check_a706f4520460_9 : Rule := ⟨"住房城乡建设部门", .source, "依据", "专项规划组织编制年度建设项目计划", "报同级人民政府批准后实施"⟩
theorem rule_a706f4520460_9 (e : Evidence) :
    review check_a706f4520460_9 e = .met ↔ fulfilled check_a706f4520460_9 e :=
  met_iff check_a706f4520460_9 e
example : tests check_a706f4520460_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第九条（节选）　户外广告设置，应当根据城市规划确定的区域功能、道路特点和所在区域的风貌、格局等统一规划，整体设计，
遵照依据核对
-/
def check_1c37f3c31ecf_9 : Rule := ⟨"户外广告设置，", .source, "根据", "城市规划确定的区域功能、道路特点和所在区域的风貌、格局等统一规划", "整体设计"⟩
theorem rule_1c37f3c31ecf_9 (e : Evidence) :
    review check_1c37f3c31ecf_9 e = .met ↔ fulfilled check_1c37f3c31ecf_9 e :=
  met_iff check_1c37f3c31ecf_9 e
example : tests check_1c37f3c31ecf_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第四十七条（节选）　招标文件要求中标人提交履约保证金的，中标人应当按照招标文件的要求提交。
遵照依据核对
-/
def check_c4f65ec0abb4_47 : Rule := ⟨"招标文件要求中标人提交履约保证金的，中标人", .source, "按照", "招标文件的要求", "提交"⟩
theorem rule_c4f65ec0abb4_47 (e : Evidence) :
    review check_c4f65ec0abb4_47 e = .met ↔ fulfilled check_c4f65ec0abb4_47 e :=
  met_iff check_c4f65ec0abb4_47 e
example : tests check_c4f65ec0abb4_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第四十八条（节选）　中标人应当按照合同约定履行义务，
遵照依据核对
-/
def check_c4f65ec0abb4_48 : Rule := ⟨"中标人", .source, "按照", "合同约定", "履行义务"⟩
theorem rule_c4f65ec0abb4_48 (e : Evidence) :
    review check_c4f65ec0abb4_48 e = .met ↔ fulfilled check_c4f65ec0abb4_48 e :=
  met_iff check_c4f65ec0abb4_48 e
example : tests check_c4f65ec0abb4_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第十三条（节选）　在文物保护单位的建设控制地带内需要修建建筑物或构筑物时，其式样、高度、体量、色调等应当与文物保护单位及其环境风貌相协调，
协调关系核对
-/
def check_da961abc1585_13 : Rule := ⟨"在文物保护单位的建设控制地带内需要修建建筑物或构筑物时，其式样、高度、体量、色调等", .relation, "与", "文物保护单位及其环境风貌", "相协调"⟩
theorem rule_da961abc1585_13 (e : Evidence) :
    review check_da961abc1585_13 e = .met ↔ fulfilled check_da961abc1585_13 e :=
  met_iff check_da961abc1585_13 e
example : tests check_da961abc1585_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第三十条（节选）　地质勘探、开采矿藏、开发地热、开凿试验井进行排水时，应当采取有效措施，防止地面沉降、水源枯竭。
明示途径核对
-/
def check_dc53312064fc_30 : Rule := ⟨"地质勘探、开采矿藏、开发地热、开凿试验井进行排水时，", .means, "采取", "有效措施", "防止地面沉降、水源枯竭"⟩
theorem rule_dc53312064fc_30 (e : Evidence) :
    review check_dc53312064fc_30 e = .met ↔ fulfilled check_dc53312064fc_30 e :=
  met_iff check_dc53312064fc_30 e
example : tests check_dc53312064fc_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第三条（节选）　引黄供水应当采取规模化、集约化管理模式，提高黄河水资源综合利用效率。
明示途径核对
-/
def check_1dbdd09f77f2_3 : Rule := ⟨"引黄供水", .means, "采取", "规模化、集约化管理模式", "提高黄河水资源综合利用效率"⟩
theorem rule_1dbdd09f77f2_3 (e : Evidence) :
    review check_1dbdd09f77f2_3 e = .met ↔ fulfilled check_1dbdd09f77f2_3 e :=
  met_iff check_1dbdd09f77f2_3 e
example : tests check_1dbdd09f77f2_3 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
