import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第十七条（节选）　承办单位应当根据热线知识库目录和标准，主动向12345热线推送最新政策和热点问题答复口径，
遵照依据核对
-/
def check_1880feb9a82f_17 : Rule := ⟨"承办单位", .source, "根据", "热线知识库目录和标准", "主动向12345热线推送最新政策和热点问题答复口径"⟩
theorem rule_1880feb9a82f_17 (e : Evidence) :
    review check_1880feb9a82f_17 e = .met ↔ fulfilled check_1880feb9a82f_17 e :=
  met_iff check_1880feb9a82f_17 e
example : tests check_1880feb9a82f_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第十八条（节选）　市、县（市）区人民政府应当根据当地经济和社会发展水平、人口结构、环境条件和全民健身活动的需求确定公共健身设施的数量、规模、种类、布局，
遵照依据核对
-/
def check_3a09da08384f_18 : Rule := ⟨"市、县（市）区人民政府", .source, "根据", "当地经济和社会发展水平、人口结构、环境条件和全民健身活动的需求", "确定公共健身设施的数量、规模、种类、布局"⟩
theorem rule_3a09da08384f_18 (e : Evidence) :
    review check_3a09da08384f_18 e = .met ↔ fulfilled check_3a09da08384f_18 e :=
  met_iff check_3a09da08384f_18 e
example : tests check_3a09da08384f_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十六条（节选）　市、县（市）人民政府城乡规划主管部门组织制定当地的城乡规划管理技术规定，应当依据国家和省的有关技术规范、规定，报市、县（市）人民政府批准后公布实施。
遵照依据核对
-/
def check_67ab0d795a1d_36 : Rule := ⟨"市、县（市）人民政府城乡规划主管部门组织制定当地的城乡规划管理技术规定，", .source, "依据", "国家和省的有关技术规范、规定", "报市、县（市）人民政府批准后公布实施"⟩
theorem rule_67ab0d795a1d_36 (e : Evidence) :
    review check_67ab0d795a1d_36 e = .met ↔ fulfilled check_67ab0d795a1d_36 e :=
  met_iff check_67ab0d795a1d_36 e
example : tests check_67ab0d795a1d_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第十一条（节选）　转让集体土地性质的房地产，应当按照国家有关规定办理。
遵照依据核对
-/
def check_988c0010ec3c_11 : Rule := ⟨"转让集体土地性质的房地产，", .source, "按照", "国家有关规定", "办理"⟩
theorem rule_988c0010ec3c_11 (e : Evidence) :
    review check_988c0010ec3c_11 e = .met ↔ fulfilled check_988c0010ec3c_11 e :=
  met_iff check_988c0010ec3c_11 e
example : tests check_988c0010ec3c_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第十六条（节选）　其他地段的应当结合工程治理、城镇建设和土地开发利用规划，分期分批予以拆除。
结合情形核对
-/
def check_1e9999bb8be1_16 : Rule := ⟨"其他地段的", .circumstance, "结合", "工程治理、城镇建设和土地开发利用规划", "分期分批予以拆除"⟩
theorem rule_1e9999bb8be1_16 (e : Evidence) :
    review check_1e9999bb8be1_16 e = .met ↔ fulfilled check_1e9999bb8be1_16 e :=
  met_iff check_1e9999bb8be1_16 e
example : tests check_1e9999bb8be1_16 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第二十七条（节选）　工资集体协商应当采取协商会议的方式进行，
明示途径核对
-/
def check_eebbfd0624f9_27 : Rule := ⟨"工资集体协商", .means, "采取", "协商会议的方式", "进行"⟩
theorem rule_eebbfd0624f9_27 (e : Evidence) :
    review check_eebbfd0624f9_27 e = .met ↔ fulfilled check_eebbfd0624f9_27 e :=
  met_iff check_eebbfd0624f9_27 e
example : tests check_eebbfd0624f9_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第十三条（节选）　邮政管理部门应当按照国家有关规定和标准加强对村邮站建设和服务的指导和支持。
遵照依据核对
-/
def check_6489091798a8_13 : Rule := ⟨"邮政管理部门", .source, "按照", "国家有关规定和标准", "加强对村邮站建设和服务的指导和支持"⟩
theorem rule_6489091798a8_13 (e : Evidence) :
    review check_6489091798a8_13 e = .met ↔ fulfilled check_6489091798a8_13 e :=
  met_iff check_6489091798a8_13 e
example : tests check_6489091798a8_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十五条（节选）　灾情稳定后，市、县级人民政府应当结合当地经济社会、自然地理、生态环境等各方面因素，科学编制灾后恢复重建规划，
结合情形核对
-/
def check_bd806be771ec_45 : Rule := ⟨"灾情稳定后，市、县级人民政府", .circumstance, "结合", "当地经济社会、自然地理、生态环境等各方面因素", "科学编制灾后恢复重建规划"⟩
theorem rule_bd806be771ec_45 (e : Evidence) :
    review check_bd806be771ec_45 e = .met ↔ fulfilled check_bd806be771ec_45 e :=
  met_iff check_bd806be771ec_45 e
example : tests check_bd806be771ec_45 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第十一条（节选）　市、县（市、区）人民政府应当采取计算机网络等先进技术建立信息共享机制，交换地震、地质、水文、气象、地理信息等方面的监测、观测信息，
明示途径核对
-/
def check_514c960d3cd1_11 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "计算机网络等先进技术建立信息共享机制", "交换地震、地质、水文、气象、地理信息等方面的监测、观测信息"⟩
theorem rule_514c960d3cd1_11 (e : Evidence) :
    review check_514c960d3cd1_11 e = .met ↔ fulfilled check_514c960d3cd1_11 e :=
  met_iff check_514c960d3cd1_11 e
example : tests check_514c960d3cd1_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
