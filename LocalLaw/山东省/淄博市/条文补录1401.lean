import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第九条（节选）　设立专利代理、专利技术贸易、专利资产评估、专利信息检索、专利咨询等中介服务机构，应当符合国家有关规定。
规定要求核对
-/
def check_c70014a067ec_9 : Rule := ⟨.provisions, "设立专利代理、专利技术贸易、专利资产评估、专利信息检索、专利咨询等中介服务机构，", "符合", "国家有关规定", []⟩
theorem rule_c70014a067ec_9 (e : Evidence) :
    review check_c70014a067ec_9 e = .unmet ↔ gap check_c70014a067ec_9 e :=
  gap_iff check_c70014a067ec_9 e
example : tests check_c70014a067ec_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第八条（节选）　有关部门编制的信息化发展专项规划，应当符合信息化发展规划，
规划方案核对
-/
def check_a29dac7b1305_8 : Rule := ⟨.planning, "有关部门编制的信息化发展专项规划，", "符合", "信息化发展规划", []⟩
theorem rule_a29dac7b1305_8 (e : Evidence) :
    review check_a29dac7b1305_8 e = .unmet ↔ gap check_a29dac7b1305_8 e :=
  gap_iff check_a29dac7b1305_8 e
example : tests check_a29dac7b1305_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第十五条（节选）　全域公园城市建设应当坚持量力而行、分步实施、质量优先、经济实用的原则，
并列原则核对
-/
def check_4e77e667146b_15 : Rule := ⟨.principles, "全域公园城市建设", "坚持", "量力而行", ["分步实施", "质量优先", "经济实用"]⟩
theorem rule_4e77e667146b_15 (e : Evidence) :
    review check_4e77e667146b_15 e = .unmet ↔ gap check_4e77e667146b_15 e :=
  gap_iff check_4e77e667146b_15 e
example : tests check_4e77e667146b_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第七条（节选）　公共汽车客运经营活动应当遵循统一管理、规模经营、公平竞争、安全营运、规范服务、便利乘客的原则。
并列原则核对
-/
def check_84ff438e164a_7 : Rule := ⟨.principles, "公共汽车客运经营活动", "遵循", "统一管理", ["规模经营", "公平竞争", "安全营运", "规范服务", "便利乘客"]⟩
theorem rule_84ff438e164a_7 (e : Evidence) :
    review check_84ff438e164a_7 e = .unmet ↔ gap check_84ff438e164a_7 e :=
  gap_iff check_84ff438e164a_7 e
example : tests check_84ff438e164a_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第四条（节选）　地下管线管理应当遵循规划先行、统筹建设、属地管理、分工负责、保障安全的原则。
并列原则核对
-/
def check_c7fd25d443ef_4 : Rule := ⟨.principles, "地下管线管理", "遵循", "规划先行", ["统筹建设", "属地管理", "分工负责", "保障安全"]⟩
theorem rule_c7fd25d443ef_4 (e : Evidence) :
    review check_c7fd25d443ef_4 e = .unmet ↔ gap check_c7fd25d443ef_4 e :=
  gap_iff check_c7fd25d443ef_4 e
example : tests check_c7fd25d443ef_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第三十二条（节选）　地下管线建设工程档案和信息的管理和使用，应当遵循标准统一、资源整合、信息共享、安全保密、综合利用的原则。
并列原则核对
-/
def check_c7fd25d443ef_32 : Rule := ⟨.principles, "地下管线建设工程档案和信息的管理和使用，", "遵循", "标准统一", ["资源整合", "信息共享", "安全保密", "综合利用"]⟩
theorem rule_c7fd25d443ef_32 (e : Evidence) :
    review check_c7fd25d443ef_32 e = .unmet ↔ gap check_c7fd25d443ef_32 e :=
  gap_iff check_c7fd25d443ef_32 e
example : tests check_c7fd25d443ef_32 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、区域协调、合理布局、节约集约利用土地和先规划后建设的原则，
并列原则核对
-/
def check_06f1855bafa6_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["区域协调", "合理布局", "节约集约利用土地和先规划后建设"]⟩
theorem rule_06f1855bafa6_3 (e : Evidence) :
    review check_06f1855bafa6_3 e = .unmet ↔ gap check_06f1855bafa6_3 e :=
  gap_iff check_06f1855bafa6_3 e
example : tests check_06f1855bafa6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第九条（节选）　各种建筑物、公共设施应当符合国家规定的城市容貌标准，
标准规范核对
-/
def check_a8d377d02356_9 : Rule := ⟨.technical, "各种建筑物、公共设施", "符合", "国家规定的城市容貌标准", []⟩
theorem rule_a8d377d02356_9 (e : Evidence) :
    review check_a8d377d02356_9 e = .unmet ↔ gap check_a8d377d02356_9 e :=
  gap_iff check_a8d377d02356_9 e
example : tests check_a8d377d02356_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第十一条（节选）　新建、改建、扩建市政基础设施工程应当执行国家技术标准、规范，
规定要求核对
-/
def check_a706f4520460_11 : Rule := ⟨.provisions, "新建、改建、扩建市政基础设施工程", "执行", "国家技术标准、规范", []⟩
theorem rule_a706f4520460_11 (e : Evidence) :
    review check_a706f4520460_11 e = .unmet ↔ gap check_a706f4520460_11 e :=
  gap_iff check_a706f4520460_11 e
example : tests check_a706f4520460_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第八条（节选）　户外广告设置专项规划应当符合土地利用总体规划、城市总体规划以及城市容貌标准的要求。
规定要求核对
-/
def check_1c37f3c31ecf_8 : Rule := ⟨.provisions, "户外广告设置专项规划", "符合", "土地利用总体规划、城市总体规划以及城市容貌标准的要求", []⟩
theorem rule_1c37f3c31ecf_8 (e : Evidence) :
    review check_1c37f3c31ecf_8 e = .unmet ↔ gap check_1c37f3c31ecf_8 e :=
  gap_iff check_1c37f3c31ecf_8 e
example : tests check_1c37f3c31ecf_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十六条（节选）　新建、改建的建筑物的外立面应当符合城市规划。
规划方案核对
-/
def check_1c37f3c31ecf_26 : Rule := ⟨.planning, "新建、改建的建筑物的外立面", "符合", "城市规划", []⟩
theorem rule_1c37f3c31ecf_26 (e : Evidence) :
    review check_1c37f3c31ecf_26 e = .unmet ↔ gap check_1c37f3c31ecf_26 e :=
  gap_iff check_1c37f3c31ecf_26 e
example : tests check_1c37f3c31ecf_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第六条（节选）　房地产开发项目应当执行绿色建筑设计标准，
标准规范核对
-/
def check_a18af50f8859_6 : Rule := ⟨.technical, "房地产开发项目", "执行", "绿色建筑设计标准", []⟩
theorem rule_a18af50f8859_6 (e : Evidence) :
    review check_a18af50f8859_6 e = .unmet ↔ gap check_a18af50f8859_6 e :=
  gap_iff check_a18af50f8859_6 e
example : tests check_a18af50f8859_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第三条（节选）　招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_c4f65ec0abb4_3 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_c4f65ec0abb4_3 (e : Evidence) :
    review check_c4f65ec0abb4_3 e = .unmet ↔ gap check_c4f65ec0abb4_3 e :=
  gap_iff check_c4f65ec0abb4_3 e
example : tests check_c4f65ec0abb4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第四条（节选）　散装水泥管理应当坚持全面规划、统一管理的原则。
并列原则核对
-/
def check_a452a06586d9_4 : Rule := ⟨.principles, "散装水泥管理", "坚持", "全面规划", ["统一管理"]⟩
theorem rule_a452a06586d9_4 (e : Evidence) :
    review check_a452a06586d9_4 e = .unmet ↔ gap check_a452a06586d9_4 e :=
  gap_iff check_a452a06586d9_4 e
example : tests check_a452a06586d9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第八条（节选）　生产、经销、运输、储存、使用散装水泥的单位和个人，应当执行国家计量规定，
规定要求核对
-/
def check_a452a06586d9_8 : Rule := ⟨.provisions, "生产、经销、运输、储存、使用散装水泥的单位和个人，", "执行", "国家计量规定", []⟩
theorem rule_a452a06586d9_8 (e : Evidence) :
    review check_a452a06586d9_8 e = .unmet ↔ gap check_a452a06586d9_8 e :=
  gap_iff check_a452a06586d9_8 e
example : tests check_a452a06586d9_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第二十四条（节选）　从事水土保持监测的机构和人员，应当遵守国家有关技术标准、规范和规程，
标准规范核对
-/
def check_24f50eb6686a_24 : Rule := ⟨.technical, "从事水土保持监测的机构和人员，", "遵守", "国家有关技术标准、规范和规程", []⟩
theorem rule_24f50eb6686a_24 (e : Evidence) :
    review check_24f50eb6686a_24 e = .unmet ↔ gap check_24f50eb6686a_24 e :=
  gap_iff check_24f50eb6686a_24 e
example : tests check_24f50eb6686a_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第三十六条（节选）　电器产品的安装、使用及其线路的设计、敷设、维护保养，应当符合消防技术标准和管理规定。
规定要求核对
-/
def check_7e20130375a1_36 : Rule := ⟨.provisions, "电器产品的安装、使用及其线路的设计、敷设、维护保养，", "符合", "消防技术标准和管理规定", []⟩
theorem rule_7e20130375a1_36 (e : Evidence) :
    review check_7e20130375a1_36 e = .unmet ↔ gap check_7e20130375a1_36 e :=
  gap_iff check_7e20130375a1_36 e
example : tests check_7e20130375a1_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第十条（节选）　现制现售饮用水原水应当符合国家生活饮用水卫生标准；
标准规范核对
-/
def check_7b057df54041_10 : Rule := ⟨.technical, "现制现售饮用水原水", "符合", "国家生活饮用水卫生标准", []⟩
theorem rule_7b057df54041_10 (e : Evidence) :
    review check_7b057df54041_10 e = .unmet ↔ gap check_7b057df54041_10 e :=
  gap_iff check_7b057df54041_10 e
example : tests check_7b057df54041_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第九条（节选）　在水库管理范围内建设桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆，其工程建设方案应当符合国家规定的防洪标准和其他有关的技术要求，
标准规范核对
-/
def check_4acb9d271eeb_9 : Rule := ⟨.technical, "在水库管理范围内建设桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆，其工程建设方案", "符合", "国家规定的防洪标准和其他有关的技术要求", []⟩
theorem rule_4acb9d271eeb_9 (e : Evidence) :
    review check_4acb9d271eeb_9 e = .unmet ↔ gap check_4acb9d271eeb_9 e :=
  gap_iff check_4acb9d271eeb_9 e
example : tests check_4acb9d271eeb_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第八条（节选）　既有住宅加装电梯应当满足建筑结构安全和消防安全等要求。
规定要求核对
-/
def check_67190466cbb5_8 : Rule := ⟨.provisions, "既有住宅加装电梯", "满足", "建筑结构安全和消防安全等要求", []⟩
theorem rule_67190466cbb5_8 (e : Evidence) :
    review check_67190466cbb5_8 e = .unmet ↔ gap check_67190466cbb5_8 e :=
  gap_iff check_67190466cbb5_8 e
example : tests check_67190466cbb5_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第九条（节选）　电梯井道、机房、底坑以及进出机房通道等建设应当符合相关规范、标准。
标准规范核对
-/
def check_67190466cbb5_9 : Rule := ⟨.technical, "电梯井道、机房、底坑以及进出机房通道等建设", "符合", "相关规范、标准", []⟩
theorem rule_67190466cbb5_9 (e : Evidence) :
    review check_67190466cbb5_9 e = .unmet ↔ gap check_67190466cbb5_9 e :=
  gap_iff check_67190466cbb5_9 e
example : tests check_67190466cbb5_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第二十四条（节选）　建筑工程建设单位、设计单位、施工单位和监理单位应当遵守建筑节能标准，
标准规范核对
-/
def check_95c5e029e881_24 : Rule := ⟨.technical, "建筑工程建设单位、设计单位、施工单位和监理单位", "遵守", "建筑节能标准", []⟩
theorem rule_95c5e029e881_24 (e : Evidence) :
    review check_95c5e029e881_24 e = .unmet ↔ gap check_95c5e029e881_24 e :=
  gap_iff check_95c5e029e881_24 e
example : tests check_95c5e029e881_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第十三条（节选）　水库保护范围内的单位排放污染物，应当符合污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求。
规定要求核对
-/
def check_8036a5a74981_13 : Rule := ⟨.provisions, "水库保护范围内的单位排放污染物，", "符合", "污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求", []⟩
theorem rule_8036a5a74981_13 (e : Evidence) :
    review check_8036a5a74981_13 e = .unmet ↔ gap check_8036a5a74981_13 e :=
  gap_iff check_8036a5a74981_13 e
example : tests check_8036a5a74981_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第三条（节选）　本市陶瓷琉璃产业发展应当遵循市场主导、政府引导、创新赋能、品牌引领、融合发展的原则。
并列原则核对
-/
def check_d51f1da6bd51_3 : Rule := ⟨.principles, "本市陶瓷琉璃产业发展", "遵循", "市场主导", ["政府引导", "创新赋能", "品牌引领", "融合发展"]⟩
theorem rule_d51f1da6bd51_3 (e : Evidence) :
    review check_d51f1da6bd51_3 e = .unmet ↔ gap check_d51f1da6bd51_3 e :=
  gap_iff check_d51f1da6bd51_3 e
example : tests check_d51f1da6bd51_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
