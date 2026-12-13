import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四十六条（节选）　自贸试验区应当通过重庆市政务数据资源共享系统实现自贸试验区内建设发展项目、贸易投资政策、金融支持和监管服务等政务信息共享。
义务限定核对·行为方式
-/
def check_13bb0ee18277_46 : Rule :=
  ⟨"自贸试验区应当", .means, "通过重庆市政务数据资源共享系统实现自贸试验区内建设发展项目、贸易投资政策、金融支持和监管服务等政务信息共享"⟩
theorem rule_13bb0ee18277_46 (e : Evidence) :
    (review check_13bb0ee18277_46 e = .matched ↔
      e.scope check_13bb0ee18277_46.context = .yes ∧ e.linked = .yes ∧
      e.action check_13bb0ee18277_46.conduct = .yes ∧ e.qualification check_13bb0ee18277_46.aspect check_13bb0ee18277_46.conduct = .yes) ∧
    (review check_13bb0ee18277_46 e = .wrongQualification ↔
      e.scope check_13bb0ee18277_46.context = .yes ∧ e.linked = .yes ∧
      e.action check_13bb0ee18277_46.conduct = .yes ∧ e.qualification check_13bb0ee18277_46.aspect check_13bb0ee18277_46.conduct = .no) :=
  outcomes check_13bb0ee18277_46 e
example : tests check_13bb0ee18277_46 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第三十二条（节选）　制定公共汽车客运票价应当依据经营成本，统筹考虑公共汽车客运优先发展、社会公众承受能力、财政状况和出行距离等因素确定。
义务限定核对·依据或标准
-/
def check_e8bbcef12b25_32 : Rule :=
  ⟨"制定公共汽车客运票价应当", .basis, "依据经营成本，统筹考虑公共汽车客运优先发展、社会公众承受能力、财政状况和出行距离等因素确定"⟩
theorem rule_e8bbcef12b25_32 (e : Evidence) :
    (review check_e8bbcef12b25_32 e = .matched ↔
      e.scope check_e8bbcef12b25_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_e8bbcef12b25_32.conduct = .yes ∧ e.qualification check_e8bbcef12b25_32.aspect check_e8bbcef12b25_32.conduct = .yes) ∧
    (review check_e8bbcef12b25_32 e = .wrongQualification ↔
      e.scope check_e8bbcef12b25_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_e8bbcef12b25_32.conduct = .yes ∧ e.qualification check_e8bbcef12b25_32.aspect check_e8bbcef12b25_32.conduct = .no) :=
  outcomes check_e8bbcef12b25_32 e
example : tests check_e8bbcef12b25_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第五十一条（节选）　快速路与快速路、主干路相交应当采用立体交叉形式，保障交通安全。
义务限定核对·行为方式
-/
def check_be7bfb6ca5d0_51 : Rule :=
  ⟨"快速路与快速路、主干路相交应当", .means, "采用立体交叉形式，保障交通安全"⟩
theorem rule_be7bfb6ca5d0_51 (e : Evidence) :
    (review check_be7bfb6ca5d0_51 e = .matched ↔
      e.scope check_be7bfb6ca5d0_51.context = .yes ∧ e.linked = .yes ∧
      e.action check_be7bfb6ca5d0_51.conduct = .yes ∧ e.qualification check_be7bfb6ca5d0_51.aspect check_be7bfb6ca5d0_51.conduct = .yes) ∧
    (review check_be7bfb6ca5d0_51 e = .wrongQualification ↔
      e.scope check_be7bfb6ca5d0_51.context = .yes ∧ e.linked = .yes ∧
      e.action check_be7bfb6ca5d0_51.conduct = .yes ∧ e.qualification check_be7bfb6ca5d0_51.aspect check_be7bfb6ca5d0_51.conduct = .no) :=
  outcomes check_be7bfb6ca5d0_51 e
example : tests check_be7bfb6ca5d0_51 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第三条（节选）　城市园林绿化应当坚持以人为本、生态优先、科学规划、因地制宜、建管并重的原则。
义务限定核对·原则要求
-/
def check_11d468cecb90_3 : Rule :=
  ⟨"城市园林绿化应当", .principle, "坚持以人为本、生态优先、科学规划、因地制宜、建管并重的原则"⟩
theorem rule_11d468cecb90_3 (e : Evidence) :
    (review check_11d468cecb90_3 e = .matched ↔
      e.scope check_11d468cecb90_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_11d468cecb90_3.conduct = .yes ∧ e.qualification check_11d468cecb90_3.aspect check_11d468cecb90_3.conduct = .yes) ∧
    (review check_11d468cecb90_3 e = .wrongQualification ↔
      e.scope check_11d468cecb90_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_11d468cecb90_3.conduct = .yes ∧ e.qualification check_11d468cecb90_3.aspect check_11d468cecb90_3.conduct = .no) :=
  outcomes check_11d468cecb90_3 e
example : tests check_11d468cecb90_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第三十六条（节选）　城市园林绿化补偿费应当专项用于城市园林绿化建设，其收费标准及管理办法由市人民政府制定。
义务限定核对·用途限定
-/
def check_11d468cecb90_36 : Rule :=
  ⟨"城市园林绿化补偿费应当", .purpose, "专项用于城市园林绿化建设，其收费标准及管理办法由市人民政府制定"⟩
theorem rule_11d468cecb90_36 (e : Evidence) :
    (review check_11d468cecb90_36 e = .matched ↔
      e.scope check_11d468cecb90_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_11d468cecb90_36.conduct = .yes ∧ e.qualification check_11d468cecb90_36.aspect check_11d468cecb90_36.conduct = .yes) ∧
    (review check_11d468cecb90_36 e = .wrongQualification ↔
      e.scope check_11d468cecb90_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_11d468cecb90_36.conduct = .yes ∧ e.qualification check_11d468cecb90_36.aspect check_11d468cecb90_36.conduct = .no) :=
  outcomes check_11d468cecb90_36 e
example : tests check_11d468cecb90_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第九条（节选）　房地产转让人应当向受让人如实告知房地产权属状况、质量安全现状和有关抵押关系、共有关系、租赁关系等情况。
义务限定核对·接收方
-/
def check_5ac1555f3637_9 : Rule :=
  ⟨"房地产转让人应当", .recipient, "向受让人如实告知房地产权属状况、质量安全现状和有关抵押关系、共有关系、租赁关系等情况"⟩
theorem rule_5ac1555f3637_9 (e : Evidence) :
    (review check_5ac1555f3637_9 e = .matched ↔
      e.scope check_5ac1555f3637_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ac1555f3637_9.conduct = .yes ∧ e.qualification check_5ac1555f3637_9.aspect check_5ac1555f3637_9.conduct = .yes) ∧
    (review check_5ac1555f3637_9 e = .wrongQualification ↔
      e.scope check_5ac1555f3637_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ac1555f3637_9.conduct = .yes ∧ e.qualification check_5ac1555f3637_9.aspect check_5ac1555f3637_9.conduct = .no) :=
  outcomes check_5ac1555f3637_9 e
example : tests check_5ac1555f3637_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第十条（节选）　房地产转让应当按照房屋基本单元进行转让。
义务限定核对·依据或标准
-/
def check_5ac1555f3637_10 : Rule :=
  ⟨"房地产转让应当", .basis, "按照房屋基本单元进行转让"⟩
theorem rule_5ac1555f3637_10 (e : Evidence) :
    (review check_5ac1555f3637_10 e = .matched ↔
      e.scope check_5ac1555f3637_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ac1555f3637_10.conduct = .yes ∧ e.qualification check_5ac1555f3637_10.aspect check_5ac1555f3637_10.conduct = .yes) ∧
    (review check_5ac1555f3637_10 e = .wrongQualification ↔
      e.scope check_5ac1555f3637_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ac1555f3637_10.conduct = .yes ∧ e.qualification check_5ac1555f3637_10.aspect check_5ac1555f3637_10.conduct = .no) :=
  outcomes check_5ac1555f3637_10 e
example : tests check_5ac1555f3637_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第十九条（节选）　向农业生产经营组织和劳动者推广的农业新技术、新品种，必须在推广地区经过试验、示范，证明具有先进性、实用性和经济合理性。
义务限定核对·时间地点或场合
-/
def check_103868b70616_19 : Rule :=
  ⟨"向农业生产经营组织和劳动者推广的农业新技术、新品种，必须", .occasion, "在推广地区经过试验、示范，证明具有先进性、实用性和经济合理性"⟩
theorem rule_103868b70616_19 (e : Evidence) :
    (review check_103868b70616_19 e = .matched ↔
      e.scope check_103868b70616_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_103868b70616_19.conduct = .yes ∧ e.qualification check_103868b70616_19.aspect check_103868b70616_19.conduct = .yes) ∧
    (review check_103868b70616_19 e = .wrongQualification ↔
      e.scope check_103868b70616_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_103868b70616_19.conduct = .yes ∧ e.qualification check_103868b70616_19.aspect check_103868b70616_19.conduct = .no) :=
  outcomes check_103868b70616_19 e
example : tests check_103868b70616_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第十三条（节选）　农民专业合作社接受国家财政直接补助或者接受他人捐赠的财产应当用于农民专业合作社的建设和发展。
义务限定核对·用途限定
-/
def check_e7d876fb22de_13 : Rule :=
  ⟨"农民专业合作社接受国家财政直接补助或者接受他人捐赠的财产应当", .purpose, "用于农民专业合作社的建设和发展"⟩
theorem rule_e7d876fb22de_13 (e : Evidence) :
    (review check_e7d876fb22de_13 e = .matched ↔
      e.scope check_e7d876fb22de_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_e7d876fb22de_13.conduct = .yes ∧ e.qualification check_e7d876fb22de_13.aspect check_e7d876fb22de_13.conduct = .yes) ∧
    (review check_e7d876fb22de_13 e = .wrongQualification ↔
      e.scope check_e7d876fb22de_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_e7d876fb22de_13.conduct = .yes ∧ e.qualification check_e7d876fb22de_13.aspect check_e7d876fb22de_13.conduct = .no) :=
  outcomes check_e7d876fb22de_13 e
example : tests check_e7d876fb22de_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第六十五条（节选）　撤职案应当以书面形式提出，写明撤职的对象和理由，并提供有关依据材料。
义务限定核对·行为方式
-/
def check_5da8a2c44507_65 : Rule :=
  ⟨"撤职案应当", .means, "以书面形式提出，写明撤职的对象和理由，并提供有关依据材料"⟩
theorem rule_5da8a2c44507_65 (e : Evidence) :
    (review check_5da8a2c44507_65 e = .matched ↔
      e.scope check_5da8a2c44507_65.context = .yes ∧ e.linked = .yes ∧
      e.action check_5da8a2c44507_65.conduct = .yes ∧ e.qualification check_5da8a2c44507_65.aspect check_5da8a2c44507_65.conduct = .yes) ∧
    (review check_5da8a2c44507_65 e = .wrongQualification ↔
      e.scope check_5da8a2c44507_65.context = .yes ∧ e.linked = .yes ∧
      e.action check_5da8a2c44507_65.conduct = .yes ∧ e.qualification check_5da8a2c44507_65.aspect check_5da8a2c44507_65.conduct = .no) :=
  outcomes check_5da8a2c44507_65 e
example : tests check_5da8a2c44507_65 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第十七条（节选）　民族自治地方应当坚持可持续发展的方针，使经济建设、资源开发与环境保护协调一致，实现人与自然的和谐发展。
义务限定核对·原则要求
-/
def check_637354c87c7d_17 : Rule :=
  ⟨"民族自治地方应当", .principle, "坚持可持续发展的方针，使经济建设、资源开发与环境保护协调一致，实现人与自然的和谐发展"⟩
theorem rule_637354c87c7d_17 (e : Evidence) :
    (review check_637354c87c7d_17 e = .matched ↔
      e.scope check_637354c87c7d_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_637354c87c7d_17.conduct = .yes ∧ e.qualification check_637354c87c7d_17.aspect check_637354c87c7d_17.conduct = .yes) ∧
    (review check_637354c87c7d_17 e = .wrongQualification ↔
      e.scope check_637354c87c7d_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_637354c87c7d_17.conduct = .yes ∧ e.qualification check_637354c87c7d_17.aspect check_637354c87c7d_17.conduct = .no) :=
  outcomes check_637354c87c7d_17 e
example : tests check_637354c87c7d_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第四十四条（节选）　审计结果以及整改情况应当作为考核、任免、奖惩领导干部和制定政策、完善制度、预算安排等的重要参考。
义务限定核对·用途限定
-/
def check_81c1be8200d1_44 : Rule :=
  ⟨"审计结果以及整改情况应当", .purpose, "作为考核、任免、奖惩领导干部和制定政策、完善制度、预算安排等的重要参考"⟩
theorem rule_81c1be8200d1_44 (e : Evidence) :
    (review check_81c1be8200d1_44 e = .matched ↔
      e.scope check_81c1be8200d1_44.context = .yes ∧ e.linked = .yes ∧
      e.action check_81c1be8200d1_44.conduct = .yes ∧ e.qualification check_81c1be8200d1_44.aspect check_81c1be8200d1_44.conduct = .yes) ∧
    (review check_81c1be8200d1_44 e = .wrongQualification ↔
      e.scope check_81c1be8200d1_44.context = .yes ∧ e.linked = .yes ∧
      e.action check_81c1be8200d1_44.conduct = .yes ∧ e.qualification check_81c1be8200d1_44.aspect check_81c1be8200d1_44.conduct = .no) :=
  outcomes check_81c1be8200d1_44 e
example : tests check_81c1be8200d1_44 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第十九条（节选）　同一选民被同时提名为两项以上职务的候选人的，本人应当以书面形式确定作为其中一项职务的候选人。
义务限定核对·行为方式
-/
def check_5dc78122069b_19 : Rule :=
  ⟨"同一选民被同时提名为两项以上职务的候选人的，本人应当", .means, "以书面形式确定作为其中一项职务的候选人"⟩
theorem rule_5dc78122069b_19 (e : Evidence) :
    (review check_5dc78122069b_19 e = .matched ↔
      e.scope check_5dc78122069b_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_5dc78122069b_19.conduct = .yes ∧ e.qualification check_5dc78122069b_19.aspect check_5dc78122069b_19.conduct = .yes) ∧
    (review check_5dc78122069b_19 e = .wrongQualification ↔
      e.scope check_5dc78122069b_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_5dc78122069b_19.conduct = .yes ∧ e.qualification check_5dc78122069b_19.aspect check_5dc78122069b_19.conduct = .no) :=
  outcomes check_5dc78122069b_19 e
example : tests check_5dc78122069b_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第四十七条（节选）　污水排放应当符合国家和本市规定的排放标准。
义务限定核对·依据或标准
-/
def check_c13323a40263_47 : Rule :=
  ⟨"污水排放应当", .basis, "符合国家和本市规定的排放标准"⟩
theorem rule_c13323a40263_47 (e : Evidence) :
    (review check_c13323a40263_47 e = .matched ↔
      e.scope check_c13323a40263_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_c13323a40263_47.conduct = .yes ∧ e.qualification check_c13323a40263_47.aspect check_c13323a40263_47.conduct = .yes) ∧
    (review check_c13323a40263_47 e = .wrongQualification ↔
      e.scope check_c13323a40263_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_c13323a40263_47.conduct = .yes ∧ e.qualification check_c13323a40263_47.aspect check_c13323a40263_47.conduct = .no) :=
  outcomes check_c13323a40263_47 e
example : tests check_c13323a40263_47 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二十一条（节选）　评标由招标人依法组建的评标委员会负责，评标委员会中的专家成员应当由招标人在建设工程勘察、设计专家库中随机抽取。
义务限定核对·实施方
-/
def check_5bd4a108cdc1_21 : Rule :=
  ⟨"评标由招标人依法组建的评标委员会负责，评标委员会中的专家成员应当", .executor, "由招标人在建设工程勘察、设计专家库中随机抽取"⟩
theorem rule_5bd4a108cdc1_21 (e : Evidence) :
    (review check_5bd4a108cdc1_21 e = .matched ↔
      e.scope check_5bd4a108cdc1_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_5bd4a108cdc1_21.conduct = .yes ∧ e.qualification check_5bd4a108cdc1_21.aspect check_5bd4a108cdc1_21.conduct = .yes) ∧
    (review check_5bd4a108cdc1_21 e = .wrongQualification ↔
      e.scope check_5bd4a108cdc1_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_5bd4a108cdc1_21.conduct = .yes ∧ e.qualification check_5bd4a108cdc1_21.aspect check_5bd4a108cdc1_21.conduct = .no) :=
  outcomes check_5bd4a108cdc1_21 e
example : tests check_5bd4a108cdc1_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二十二条（节选）　发包方应当将建设工程勘察、设计业务发包给具有相应勘察、设计资质的单位。
义务限定核对·处置对象
-/
def check_5bd4a108cdc1_22 : Rule :=
  ⟨"发包方应当", .subjectMatter, "将建设工程勘察、设计业务发包给具有相应勘察、设计资质的单位"⟩
theorem rule_5bd4a108cdc1_22 (e : Evidence) :
    (review check_5bd4a108cdc1_22 e = .matched ↔
      e.scope check_5bd4a108cdc1_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_5bd4a108cdc1_22.conduct = .yes ∧ e.qualification check_5bd4a108cdc1_22.aspect check_5bd4a108cdc1_22.conduct = .yes) ∧
    (review check_5bd4a108cdc1_22 e = .wrongQualification ↔
      e.scope check_5bd4a108cdc1_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_5bd4a108cdc1_22.conduct = .yes ∧ e.qualification check_5bd4a108cdc1_22.aspect check_5bd4a108cdc1_22.conduct = .no) :=
  outcomes check_5bd4a108cdc1_22 e
example : tests check_5bd4a108cdc1_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第三十三条（节选）　公益性的科技馆、展览馆、美术馆应当向学校或者社会团体组织的未成年人集体参观和随家长及其他监护人参观的未成年人免费开放。
义务限定核对·接收方
-/
def check_3319b6f498f7_33 : Rule :=
  ⟨"公益性的科技馆、展览馆、美术馆应当", .recipient, "向学校或者社会团体组织的未成年人集体参观和随家长及其他监护人参观的未成年人免费开放"⟩
theorem rule_3319b6f498f7_33 (e : Evidence) :
    (review check_3319b6f498f7_33 e = .matched ↔
      e.scope check_3319b6f498f7_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_3319b6f498f7_33.conduct = .yes ∧ e.qualification check_3319b6f498f7_33.aspect check_3319b6f498f7_33.conduct = .yes) ∧
    (review check_3319b6f498f7_33 e = .wrongQualification ↔
      e.scope check_3319b6f498f7_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_3319b6f498f7_33.conduct = .yes ∧ e.qualification check_3319b6f498f7_33.aspect check_3319b6f498f7_33.conduct = .no) :=
  outcomes check_3319b6f498f7_33 e
example : tests check_3319b6f498f7_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第十条（节选）　制定标准应当在科学技术研究成果和社会实践经验的基础上，深入调查论证，广泛征求意见，保证标准的科学性、规范性、时效性、引领性，提高标准质量。
义务限定核对·时间地点或场合
-/
def check_3439c55e06f6_10 : Rule :=
  ⟨"制定标准应当", .occasion, "在科学技术研究成果和社会实践经验的基础上，深入调查论证，广泛征求意见，保证标准的科学性、规范性、时效性、引领性，提高标准质量"⟩
theorem rule_3439c55e06f6_10 (e : Evidence) :
    (review check_3439c55e06f6_10 e = .matched ↔
      e.scope check_3439c55e06f6_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_3439c55e06f6_10.conduct = .yes ∧ e.qualification check_3439c55e06f6_10.aspect check_3439c55e06f6_10.conduct = .yes) ∧
    (review check_3439c55e06f6_10 e = .wrongQualification ↔
      e.scope check_3439c55e06f6_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_3439c55e06f6_10.conduct = .yes ∧ e.qualification check_3439c55e06f6_10.aspect check_3439c55e06f6_10.conduct = .no) :=
  outcomes check_3439c55e06f6_10 e
example : tests check_3439c55e06f6_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第六条（节选）　开发、利用、节约、保护水资源和防治水害应当按照流域、区域统一制定综合规划和专业规划。
义务限定核对·依据或标准
-/
def check_53a67d8c3adb_6 : Rule :=
  ⟨"开发、利用、节约、保护水资源和防治水害应当", .basis, "按照流域、区域统一制定综合规划和专业规划"⟩
theorem rule_53a67d8c3adb_6 (e : Evidence) :
    (review check_53a67d8c3adb_6 e = .matched ↔
      e.scope check_53a67d8c3adb_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_53a67d8c3adb_6.conduct = .yes ∧ e.qualification check_53a67d8c3adb_6.aspect check_53a67d8c3adb_6.conduct = .yes) ∧
    (review check_53a67d8c3adb_6 e = .wrongQualification ↔
      e.scope check_53a67d8c3adb_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_53a67d8c3adb_6.conduct = .yes ∧ e.qualification check_53a67d8c3adb_6.aspect check_53a67d8c3adb_6.conduct = .no) :=
  outcomes check_53a67d8c3adb_6 e
example : tests check_53a67d8c3adb_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十七条（节选）　河道采砂应当符合采砂规划。
义务限定核对·依据或标准
-/
def check_d67616795869_27 : Rule :=
  ⟨"河道采砂应当", .basis, "符合采砂规划"⟩
theorem rule_d67616795869_27 (e : Evidence) :
    (review check_d67616795869_27 e = .matched ↔
      e.scope check_d67616795869_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_d67616795869_27.conduct = .yes ∧ e.qualification check_d67616795869_27.aspect check_d67616795869_27.conduct = .yes) ∧
    (review check_d67616795869_27 e = .wrongQualification ↔
      e.scope check_d67616795869_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_d67616795869_27.conduct = .yes ∧ e.qualification check_d67616795869_27.aspect check_d67616795869_27.conduct = .no) :=
  outcomes check_d67616795869_27 e
example : tests check_d67616795869_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第五条（节选）　业主大会、业主委员会、物业服务企业等应当在社区党组织的领导下依法依规开展物业管理活动。
义务限定核对·时间地点或场合
-/
def check_53b44a05d5c7_5 : Rule :=
  ⟨"业主大会、业主委员会、物业服务企业等应当", .occasion, "在社区党组织的领导下依法依规开展物业管理活动"⟩
theorem rule_53b44a05d5c7_5 (e : Evidence) :
    (review check_53b44a05d5c7_5 e = .matched ↔
      e.scope check_53b44a05d5c7_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_53b44a05d5c7_5.conduct = .yes ∧ e.qualification check_53b44a05d5c7_5.aspect check_53b44a05d5c7_5.conduct = .yes) ∧
    (review check_53b44a05d5c7_5 e = .wrongQualification ↔
      e.scope check_53b44a05d5c7_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_53b44a05d5c7_5.conduct = .yes ∧ e.qualification check_53b44a05d5c7_5.aspect check_53b44a05d5c7_5.conduct = .no) :=
  outcomes check_53b44a05d5c7_5 e
example : tests check_53b44a05d5c7_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第十四条（节选）　业主大会议事规则应当对业主大会议事方式、表决程序，业主投票权确定办法、业主委员会的组成等事项依法作出约定。
义务限定核对·所涉对象
-/
def check_53b44a05d5c7_14 : Rule :=
  ⟨"业主大会议事规则应当", .target, "对业主大会议事方式、表决程序，业主投票权确定办法、业主委员会的组成等事项依法作出约定"⟩
theorem rule_53b44a05d5c7_14 (e : Evidence) :
    (review check_53b44a05d5c7_14 e = .matched ↔
      e.scope check_53b44a05d5c7_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_53b44a05d5c7_14.conduct = .yes ∧ e.qualification check_53b44a05d5c7_14.aspect check_53b44a05d5c7_14.conduct = .yes) ∧
    (review check_53b44a05d5c7_14 e = .wrongQualification ↔
      e.scope check_53b44a05d5c7_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_53b44a05d5c7_14.conduct = .yes ∧ e.qualification check_53b44a05d5c7_14.aspect check_53b44a05d5c7_14.conduct = .no) :=
  outcomes check_53b44a05d5c7_14 e
example : tests check_53b44a05d5c7_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第十六条（节选）　船舶航行、停泊、作业，以及从事有关作业活动，排放噪声应当符合国家规定。
义务限定核对·依据或标准
-/
def check_f2ca92bce3e8_16 : Rule :=
  ⟨"船舶航行、停泊、作业，以及从事有关作业活动，排放噪声应当", .basis, "符合国家规定"⟩
theorem rule_f2ca92bce3e8_16 (e : Evidence) :
    (review check_f2ca92bce3e8_16 e = .matched ↔
      e.scope check_f2ca92bce3e8_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_f2ca92bce3e8_16.conduct = .yes ∧ e.qualification check_f2ca92bce3e8_16.aspect check_f2ca92bce3e8_16.conduct = .yes) ∧
    (review check_f2ca92bce3e8_16 e = .wrongQualification ↔
      e.scope check_f2ca92bce3e8_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_f2ca92bce3e8_16.conduct = .yes ∧ e.qualification check_f2ca92bce3e8_16.aspect check_f2ca92bce3e8_16.conduct = .no) :=
  outcomes check_f2ca92bce3e8_16 e
example : tests check_f2ca92bce3e8_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第十三条（节选）　制定规范性文件一般应当按照必要性研究、起草、征求意见、论证、合法性审查、集体讨论决定和公布等程序进行。
义务限定核对·依据或标准
-/
def check_4b078fa4f571_13 : Rule :=
  ⟨"制定规范性文件一般应当", .basis, "按照必要性研究、起草、征求意见、论证、合法性审查、集体讨论决定和公布等程序进行"⟩
theorem rule_4b078fa4f571_13 (e : Evidence) :
    (review check_4b078fa4f571_13 e = .matched ↔
      e.scope check_4b078fa4f571_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_4b078fa4f571_13.conduct = .yes ∧ e.qualification check_4b078fa4f571_13.aspect check_4b078fa4f571_13.conduct = .yes) ∧
    (review check_4b078fa4f571_13 e = .wrongQualification ↔
      e.scope check_4b078fa4f571_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_4b078fa4f571_13.conduct = .yes ∧ e.qualification check_4b078fa4f571_13.aspect check_4b078fa4f571_13.conduct = .no) :=
  outcomes check_4b078fa4f571_13 e
example : tests check_4b078fa4f571_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
