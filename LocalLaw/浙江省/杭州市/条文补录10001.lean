import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第三十二条（节选）　车辆驾驶人应当按照公路管理机构的引导，主动接受检查。
义务限定核对·依据或标准
-/
def check_a731c7e7d414_32 : Rule :=
  ⟨"车辆驾驶人应当", .basis, "按照公路管理机构的引导，主动接受检查"⟩
theorem rule_a731c7e7d414_32 (e : Evidence) :
    (review check_a731c7e7d414_32 e = .matched ↔
      e.scope check_a731c7e7d414_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_a731c7e7d414_32.conduct = .yes ∧ e.qualification check_a731c7e7d414_32.aspect check_a731c7e7d414_32.conduct = .yes) ∧
    (review check_a731c7e7d414_32 e = .wrongQualification ↔
      e.scope check_a731c7e7d414_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_a731c7e7d414_32.conduct = .yes ∧ e.qualification check_a731c7e7d414_32.aspect check_a731c7e7d414_32.conduct = .no) :=
  outcomes check_a731c7e7d414_32 e
example : tests check_a731c7e7d414_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三十五条（节选）　农村公路的运营应当坚持城乡统筹、客货邮并举、融合发展，与区域产业特点、交通需求等相适应，提升农村客运和物流服务水平。
义务限定核对·原则要求
-/
def check_70255d153d62_35 : Rule :=
  ⟨"农村公路的运营应当", .principle, "坚持城乡统筹、客货邮并举、融合发展，与区域产业特点、交通需求等相适应，提升农村客运和物流服务水平"⟩
theorem rule_70255d153d62_35 (e : Evidence) :
    (review check_70255d153d62_35 e = .matched ↔
      e.scope check_70255d153d62_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_70255d153d62_35.conduct = .yes ∧ e.qualification check_70255d153d62_35.aspect check_70255d153d62_35.conduct = .yes) ∧
    (review check_70255d153d62_35 e = .wrongQualification ↔
      e.scope check_70255d153d62_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_70255d153d62_35.conduct = .yes ∧ e.qualification check_70255d153d62_35.aspect check_70255d153d62_35.conduct = .no) :=
  outcomes check_70255d153d62_35 e
example : tests check_70255d153d62_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第三十四条（节选）　居住区名称标志应当在按规划要求完成全部建设内容前设置。
义务限定核对·时间地点或场合
-/
def check_de0b118bafec_34 : Rule :=
  ⟨"居住区名称标志应当", .occasion, "在按规划要求完成全部建设内容前设置"⟩
theorem rule_de0b118bafec_34 (e : Evidence) :
    (review check_de0b118bafec_34 e = .matched ↔
      e.scope check_de0b118bafec_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_de0b118bafec_34.conduct = .yes ∧ e.qualification check_de0b118bafec_34.aspect check_de0b118bafec_34.conduct = .yes) ∧
    (review check_de0b118bafec_34 e = .wrongQualification ↔
      e.scope check_de0b118bafec_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_de0b118bafec_34.conduct = .yes ∧ e.qualification check_de0b118bafec_34.aspect check_de0b118bafec_34.conduct = .no) :=
  outcomes check_de0b118bafec_34 e
example : tests check_de0b118bafec_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第二条（节选）　居民委员会是居民自我管理、自我教育、自我服务的基层群众性自治组织，居民委员会的活动应当在宪法、法律、法规规定的范围内进行。
义务限定核对·时间地点或场合
-/
def check_ce621314ae84_2 : Rule :=
  ⟨"居民委员会是居民自我管理、自我教育、自我服务的基层群众性自治组织，居民委员会的活动应当", .occasion, "在宪法、法律、法规规定的范围内进行"⟩
theorem rule_ce621314ae84_2 (e : Evidence) :
    (review check_ce621314ae84_2 e = .matched ↔
      e.scope check_ce621314ae84_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_ce621314ae84_2.conduct = .yes ∧ e.qualification check_ce621314ae84_2.aspect check_ce621314ae84_2.conduct = .yes) ∧
    (review check_ce621314ae84_2 e = .wrongQualification ↔
      e.scope check_ce621314ae84_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_ce621314ae84_2.conduct = .yes ∧ e.qualification check_ce621314ae84_2.aspect check_ce621314ae84_2.conduct = .no) :=
  outcomes check_ce621314ae84_2 e
example : tests check_ce621314ae84_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第三条（节选）　促进数据流通交易应当坚持政府引导、市场主导，依法合规、优质供给，包容审慎、安全发展的原则。
义务限定核对·原则要求
-/
def check_920313a43a78_3 : Rule :=
  ⟨"促进数据流通交易应当", .principle, "坚持政府引导、市场主导，依法合规、优质供给，包容审慎、安全发展的原则"⟩
theorem rule_920313a43a78_3 (e : Evidence) :
    (review check_920313a43a78_3 e = .matched ↔
      e.scope check_920313a43a78_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_920313a43a78_3.conduct = .yes ∧ e.qualification check_920313a43a78_3.aspect check_920313a43a78_3.conduct = .yes) ∧
    (review check_920313a43a78_3 e = .wrongQualification ↔
      e.scope check_920313a43a78_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_920313a43a78_3.conduct = .yes ∧ e.qualification check_920313a43a78_3.aspect check_920313a43a78_3.conduct = .no) :=
  outcomes check_920313a43a78_3 e
example : tests check_920313a43a78_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第二十三条（节选）　各级国家档案馆应当利用馆藏档案资源，编纂出版档案史料，举办陈列、展览等活动，实现档案资源社会化服务，拓宽档案馆的服务功能。
义务限定核对·行为方式
-/
def check_36b6f5904303_23 : Rule :=
  ⟨"各级国家档案馆应当", .means, "利用馆藏档案资源，编纂出版档案史料，举办陈列、展览等活动，实现档案资源社会化服务，拓宽档案馆的服务功能"⟩
theorem rule_36b6f5904303_23 (e : Evidence) :
    (review check_36b6f5904303_23 e = .matched ↔
      e.scope check_36b6f5904303_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_36b6f5904303_23.conduct = .yes ∧ e.qualification check_36b6f5904303_23.aspect check_36b6f5904303_23.conduct = .yes) ∧
    (review check_36b6f5904303_23 e = .wrongQualification ↔
      e.scope check_36b6f5904303_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_36b6f5904303_23.conduct = .yes ∧ e.qualification check_36b6f5904303_23.aspect check_36b6f5904303_23.conduct = .no) :=
  outcomes check_36b6f5904303_23 e
example : tests check_36b6f5904303_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二十七条（节选）　水上活动经营者、管理者或者组织者应当在水上活动区域范围的边界设置明显标志，在活动期限内保持标志完好，并在活动期限届满后及时清除。
义务限定核对·时间地点或场合
-/
def check_c5fc6d525c75_27 : Rule :=
  ⟨"水上活动经营者、管理者或者组织者应当", .occasion, "在水上活动区域范围的边界设置明显标志，在活动期限内保持标志完好，并在活动期限届满后及时清除"⟩
theorem rule_c5fc6d525c75_27 (e : Evidence) :
    (review check_c5fc6d525c75_27 e = .matched ↔
      e.scope check_c5fc6d525c75_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_c5fc6d525c75_27.conduct = .yes ∧ e.qualification check_c5fc6d525c75_27.aspect check_c5fc6d525c75_27.conduct = .yes) ∧
    (review check_c5fc6d525c75_27 e = .wrongQualification ↔
      e.scope check_c5fc6d525c75_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_c5fc6d525c75_27.conduct = .yes ∧ e.qualification check_c5fc6d525c75_27.aspect check_c5fc6d525c75_27.conduct = .no) :=
  outcomes check_c5fc6d525c75_27 e
example : tests check_c5fc6d525c75_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第六十八条（节选）　物业交付时，建设单位应当按照专有部分面积及同一交存标准向业主收取，其余部分的首期物业专项维修资金由建设单位承担。
义务限定核对·依据或标准
-/
def check_2b7f3803d975_68 : Rule :=
  ⟨"物业交付时，建设单位应当", .basis, "按照专有部分面积及同一交存标准向业主收取，其余部分的首期物业专项维修资金由建设单位承担"⟩
theorem rule_2b7f3803d975_68 (e : Evidence) :
    (review check_2b7f3803d975_68 e = .matched ↔
      e.scope check_2b7f3803d975_68.context = .yes ∧ e.linked = .yes ∧
      e.action check_2b7f3803d975_68.conduct = .yes ∧ e.qualification check_2b7f3803d975_68.aspect check_2b7f3803d975_68.conduct = .yes) ∧
    (review check_2b7f3803d975_68 e = .wrongQualification ↔
      e.scope check_2b7f3803d975_68.context = .yes ∧ e.linked = .yes ∧
      e.action check_2b7f3803d975_68.conduct = .yes ∧ e.qualification check_2b7f3803d975_68.aspect check_2b7f3803d975_68.conduct = .no) :=
  outcomes check_2b7f3803d975_68 e
example : tests check_2b7f3803d975_68 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第二十四条（节选）　科技场馆、科技活动中心和科普教育基地应当通过展览、讲座和互动参与等形式普及科学技术知识，促进公众对科学技术发展的了解。
义务限定核对·行为方式
-/
def check_beb278225c00_24 : Rule :=
  ⟨"科技场馆、科技活动中心和科普教育基地应当", .means, "通过展览、讲座和互动参与等形式普及科学技术知识，促进公众对科学技术发展的了解"⟩
theorem rule_beb278225c00_24 (e : Evidence) :
    (review check_beb278225c00_24 e = .matched ↔
      e.scope check_beb278225c00_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_beb278225c00_24.conduct = .yes ∧ e.qualification check_beb278225c00_24.aspect check_beb278225c00_24.conduct = .yes) ∧
    (review check_beb278225c00_24 e = .wrongQualification ↔
      e.scope check_beb278225c00_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_beb278225c00_24.conduct = .yes ∧ e.qualification check_beb278225c00_24.aspect check_beb278225c00_24.conduct = .no) :=
  outcomes check_beb278225c00_24 e
example : tests check_beb278225c00_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第十三条（节选）　街道居民议事会应当在人大街道工委的指导下制定街道居民议事会议事细则。
义务限定核对·时间地点或场合
-/
def check_5cd558f4c739_13 : Rule :=
  ⟨"街道居民议事会应当", .occasion, "在人大街道工委的指导下制定街道居民议事会议事细则"⟩
theorem rule_5cd558f4c739_13 (e : Evidence) :
    (review check_5cd558f4c739_13 e = .matched ↔
      e.scope check_5cd558f4c739_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_5cd558f4c739_13.conduct = .yes ∧ e.qualification check_5cd558f4c739_13.aspect check_5cd558f4c739_13.conduct = .yes) ∧
    (review check_5cd558f4c739_13 e = .wrongQualification ↔
      e.scope check_5cd558f4c739_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_5cd558f4c739_13.conduct = .yes ∧ e.qualification check_5cd558f4c739_13.aspect check_5cd558f4c739_13.conduct = .no) :=
  outcomes check_5cd558f4c739_13 e
example : tests check_5cd558f4c739_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第三条（节选）　钱塘新区应当坚持全方位融入长三角一体化发展国家战略，着力打造世界级智能制造产业集群、长三角地区产城融合发展示范区、全省标志性战略性改革开放大平台、杭州湾数字经济与高端制造融合创新发展引领区，建设中国特色社会主义共同富裕先行和省域现代化先行的示范区。
义务限定核对·原则要求
-/
def check_00a0a3d1088b_3 : Rule :=
  ⟨"钱塘新区应当", .principle, "坚持全方位融入长三角一体化发展国家战略，着力打造世界级智能制造产业集群、长三角地区产城融合发展示范区、全省标志性战略性改革开放大平台、杭州湾数字经济与高端制造融合创新发展引领区，建设中国特色社会主义共同富裕先行和省域现代化先行的示范区"⟩
theorem rule_00a0a3d1088b_3 (e : Evidence) :
    (review check_00a0a3d1088b_3 e = .matched ↔
      e.scope check_00a0a3d1088b_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_00a0a3d1088b_3.conduct = .yes ∧ e.qualification check_00a0a3d1088b_3.aspect check_00a0a3d1088b_3.conduct = .yes) ∧
    (review check_00a0a3d1088b_3 e = .wrongQualification ↔
      e.scope check_00a0a3d1088b_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_00a0a3d1088b_3.conduct = .yes ∧ e.qualification check_00a0a3d1088b_3.aspect check_00a0a3d1088b_3.conduct = .no) :=
  outcomes check_00a0a3d1088b_3 e
example : tests check_00a0a3d1088b_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
