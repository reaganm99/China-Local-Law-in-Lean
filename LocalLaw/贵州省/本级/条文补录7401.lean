import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第六十九条（节选）　省人民政府自然资源、农业农村主管部门应当按照各自职责，对市州、县级人民政府及其有关部门落实村民住宅建设用地规划、执行土地利用年度计划、加强宅基地管理等情况开展监督、检查，
明列依据与办理记录核对
-/
def check_3d4c7a530326_69 : Rule :=
  ⟨"省人民政府自然资源、农业农村主管部门", .duty, .division, "按照各自职责", "对市州、县级人民政府及其有关部门落实村民住宅建设用地规划、执行土地利用年度计划、加强宅基地管理等情况开展监督、检查"⟩
theorem rule_3d4c7a530326_69 (e : Evidence) :
    review check_3d4c7a530326_69 e = .matched ↔ confirmed check_3d4c7a530326_69 e :=
  matched_iff check_3d4c7a530326_69 e
example : tests check_3d4c7a530326_69 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第九条（节选）　生产者、销售者按《产品质量法》和本条例的规定承担产品质量责任并履行义务。
明列依据与办理记录核对
-/
def check_aa7ebbb6ff91_9 : Rule :=
  ⟨"生产者、销售者", .record, .rule, "按《产品质量法》和本条例的规定", "承担产品质量责任并履行义务"⟩
theorem rule_aa7ebbb6ff91_9 (e : Evidence) :
    review check_aa7ebbb6ff91_9 e = .matched ↔ confirmed check_aa7ebbb6ff91_9 e :=
  matched_iff check_aa7ebbb6ff91_9 e
example : tests check_aa7ebbb6ff91_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第三十条（节选）　省人民代表大会审议地方性法规案,按照《中华人民共和国立法法》和《贵州省地方立法条例》的规定办理。
明列依据与办理记录核对
-/
def check_50fde4d989b9_30 : Rule :=
  ⟨"省人民代表大会审议地方性法规案,", .record, .rule, "按照《中华人民共和国立法法》和《贵州省地方立法条例》的规定", "办理"⟩
theorem rule_50fde4d989b9_30 (e : Evidence) :
    review check_50fde4d989b9_30 e = .matched ↔ confirmed check_50fde4d989b9_30 e :=
  matched_iff check_50fde4d989b9_30 e
example : tests check_50fde4d989b9_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_8e9648ee3ad4_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_8e9648ee3ad4_2 (e : Evidence) :
    review check_8e9648ee3ad4_2 e = .matched ↔ confirmed check_8e9648ee3ad4_2 e :=
  matched_iff check_8e9648ee3ad4_2 e
example : tests check_8e9648ee3ad4_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十七条（节选）　法规案的提出、审议、批准，按照《贵州省地方立法条例》的规定执行。
明列依据与办理记录核对
-/
def check_8e9648ee3ad4_27 : Rule :=
  ⟨"法规案的提出、审议、批准，", .record, .rule, "按照《贵州省地方立法条例》的规定", "执行"⟩
theorem rule_8e9648ee3ad4_27 (e : Evidence) :
    review check_8e9648ee3ad4_27 e = .matched ↔ confirmed check_8e9648ee3ad4_27 e :=
  matched_iff check_8e9648ee3ad4_27 e
example : tests check_8e9648ee3ad4_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_98c09cfc92aa_2 : Rule :=
  ⟨"省人民代表大会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_98c09cfc92aa_2 (e : Evidence) :
    review check_98c09cfc92aa_2 e = .matched ↔ confirmed check_98c09cfc92aa_2 e :=
  matched_iff check_98c09cfc92aa_2 e
example : tests check_98c09cfc92aa_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第三十七条（节选）　省人民代表大会审议地方性法规案，按照《中华人民共和国立法法》和《贵州省地方立法条例》的规定办理。
明列依据与办理记录核对
-/
def check_98c09cfc92aa_37 : Rule :=
  ⟨"省人民代表大会审议地方性法规案，", .record, .rule, "按照《中华人民共和国立法法》和《贵州省地方立法条例》的规定", "办理"⟩
theorem rule_98c09cfc92aa_37 (e : Evidence) :
    review check_98c09cfc92aa_37 e = .matched ↔ confirmed check_98c09cfc92aa_37 e :=
  matched_iff check_98c09cfc92aa_37 e
example : tests check_98c09cfc92aa_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第三十条（节选）　县级以上人民政府应当根据需要安排优秀民族文化传承发展资金，
实际情况和需要核对
-/
def check_e4d9db9a20ae_30 : Rule :=
  ⟨"县级以上人民政府", .duty, .need, "根据需要", "安排优秀民族文化传承发展资金"⟩
theorem rule_e4d9db9a20ae_30 (e : Evidence) :
    review check_e4d9db9a20ae_30 e = .matched ↔ confirmed check_e4d9db9a20ae_30 e :=
  matched_iff check_e4d9db9a20ae_30 e
example : tests check_e4d9db9a20ae_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第五十二条（节选）　对代表国家和本省参加国际、国内重大比赛取得优异成绩的运动员及其培养单位或者个人，按照有关规定给予奖励。
明列依据与办理记录核对
-/
def check_c455b91e5b79_52 : Rule :=
  ⟨"对代表国家和本省参加国际、国内重大比赛取得优异成绩的运动员及其培养单位或者个人，", .record, .rule, "按照有关规定", "给予奖励"⟩
theorem rule_c455b91e5b79_52 (e : Evidence) :
    review check_c455b91e5b79_52 e = .matched ↔ confirmed check_c455b91e5b79_52 e :=
  matched_iff check_c455b91e5b79_52 e
example : tests check_c455b91e5b79_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第十二条（节选）　财政转移支付资金和一般性财政转移支付中均衡性转移支付增量向民族地区倾斜，专项转移支付按照规定直接分配到民族地区。
明列依据与办理记录核对
-/
def check_35fdb7b54d77_12 : Rule :=
  ⟨"财政转移支付资金和一般性财政转移支付中均衡性转移支付增量向民族地区倾斜，专项转移支付", .record, .rule, "按照规定", "直接分配到民族地区"⟩
theorem rule_35fdb7b54d77_12 (e : Evidence) :
    review check_35fdb7b54d77_12 e = .matched ↔ confirmed check_35fdb7b54d77_12 e :=
  matched_iff check_35fdb7b54d77_12 e
example : tests check_35fdb7b54d77_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第十一条（节选）　车站、机场等单位应当根据实际情况，在场地、配套设施设备等方面为图书室或者服务网点建设提供必要支持。
实际情况和需要核对
-/
def check_3b1abaed1961_11 : Rule :=
  ⟨"车站、机场等单位", .duty, .circumstance, "根据实际情况", "在场地、配套设施设备等方面为图书室或者服务网点建设提供必要支持"⟩
theorem rule_3b1abaed1961_11 (e : Evidence) :
    review check_3b1abaed1961_11 e = .matched ↔ confirmed check_3b1abaed1961_11 e :=
  matched_iff check_3b1abaed1961_11 e
example : tests check_3b1abaed1961_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十九条（节选）　辅警的招聘按照招聘简章公布的报名、笔试、面试、体能测试、体检、政治考察、公示等程序实施，
明列依据与办理记录核对
-/
def check_0eed7c43ff5b_19 : Rule :=
  ⟨"辅警的招聘", .record, .process, "按照招聘简章公布的报名、笔试、面试、体能测试、体检、政治考察、公示等程序", "实施"⟩
theorem rule_0eed7c43ff5b_19 (e : Evidence) :
    review check_0eed7c43ff5b_19 e = .matched ↔ confirmed check_0eed7c43ff5b_19 e :=
  matched_iff check_0eed7c43ff5b_19 e
example : tests check_0eed7c43ff5b_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第四十二条（节选）　辅警因公（工）负伤、致残、死亡的，按照工伤保险等有关规定执行。
明列依据与办理记录核对
-/
def check_0eed7c43ff5b_42 : Rule :=
  ⟨"辅警因公（工）负伤、致残、死亡的，", .record, .rule, "按照工伤保险等有关规定", "执行"⟩
theorem rule_0eed7c43ff5b_42 (e : Evidence) :
    review check_0eed7c43ff5b_42 e = .matched ↔ confirmed check_0eed7c43ff5b_42 e :=
  matched_iff check_0eed7c43ff5b_42 e
example : tests check_0eed7c43ff5b_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第二十三条（节选）　评估机构所需条件和评估具体办法，按国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_6ef9cc845d8f_23 : Rule :=
  ⟨"评估机构所需条件和评估具体办法，", .record, .rule, "按国家和省有关规定", "执行"⟩
theorem rule_6ef9cc845d8f_23 (e : Evidence) :
    review check_6ef9cc845d8f_23 e = .matched ↔ confirmed check_6ef9cc845d8f_23 e :=
  matched_iff check_6ef9cc845d8f_23 e
example : tests check_6ef9cc845d8f_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第十七条（节选）　工业固体废物的处置场按照国家标准进行建设、监理和验收。
明列依据与办理记录核对
-/
def check_8be41f09ca4b_17 : Rule :=
  ⟨"工业固体废物的处置场", .record, .standard, "按照国家标准", "进行建设、监理和验收"⟩
theorem rule_8be41f09ca4b_17 (e : Evidence) :
    review check_8be41f09ca4b_17 e = .matched ↔ confirmed check_8be41f09ca4b_17 e :=
  matched_iff check_8be41f09ca4b_17 e
example : tests check_8be41f09ca4b_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第十四条（节选）　逾期不改的，依照有关规定处理。
明列依据与办理记录核对
-/
def check_16e2b46b2076_14 : Rule :=
  ⟨"逾期不改的，", .record, .rule, "依照有关规定", "处理"⟩
theorem rule_16e2b46b2076_14 (e : Evidence) :
    review check_16e2b46b2076_14 e = .matched ↔ confirmed check_16e2b46b2076_14 e :=
  matched_iff check_16e2b46b2076_14 e
example : tests check_16e2b46b2076_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第四十二条（节选）　民族自治地方报请批准的对有关法律、行政法规的变通规定或者补充规定，按自治条例、单行条例的批准程序办理。
明列依据与办理记录核对
-/
def check_3f94a88eb82f_42 : Rule :=
  ⟨"民族自治地方报请批准的对有关法律、行政法规的变通规定或者补充规定，", .record, .process, "按自治条例、单行条例的批准程序", "办理"⟩
theorem rule_3f94a88eb82f_42 (e : Evidence) :
    review check_3f94a88eb82f_42 e = .matched ↔ confirmed check_3f94a88eb82f_42 e :=
  matched_iff check_3f94a88eb82f_42 e
example : tests check_3f94a88eb82f_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第十二条（节选）　管道燃气特许经营活动，按照《贵州省市政公用事业特许经营管理条例》和国家有关规定执行。
明列依据与办理记录核对
-/
def check_fd9490a6d090_12 : Rule :=
  ⟨"管道燃气特许经营活动，", .record, .rule, "按照《贵州省市政公用事业特许经营管理条例》和国家有关规定", "执行"⟩
theorem rule_fd9490a6d090_12 (e : Evidence) :
    review check_fd9490a6d090_12 e = .matched ↔ confirmed check_fd9490a6d090_12 e :=
  matched_iff check_fd9490a6d090_12 e
example : tests check_fd9490a6d090_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第十四条（节选）　基本农田保护区内已建成的砖瓦窑等非农业建设设施，应当根据土地利用总体规划，限期搬迁或者拆除，
明列依据与办理记录核对
-/
def check_a5f4787c5811_14 : Rule :=
  ⟨"基本农田保护区内已建成的砖瓦窑等非农业建设设施，", .duty, .plan, "根据土地利用总体规划", "限期搬迁或者拆除"⟩
theorem rule_a5f4787c5811_14 (e : Evidence) :
    review check_a5f4787c5811_14 e = .matched ↔ confirmed check_a5f4787c5811_14 e :=
  matched_iff check_a5f4787c5811_14 e
example : tests check_a5f4787c5811_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十七条（节选）　安顺市人民政府应当依照安顺屯堡文化遗产保护规划，对有关的经营活动进行指导、监督和管理，
明列依据与办理记录核对
-/
def check_f0a9db752601_27 : Rule :=
  ⟨"安顺市人民政府", .duty, .plan, "依照安顺屯堡文化遗产保护规划", "对有关的经营活动进行指导、监督和管理"⟩
theorem rule_f0a9db752601_27 (e : Evidence) :
    review check_f0a9db752601_27 e = .matched ↔ confirmed check_f0a9db752601_27 e :=
  matched_iff check_f0a9db752601_27 e
example : tests check_f0a9db752601_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第三十二条（节选）　开发利用安顺屯堡文化遗产资源的经营者或者经营单位根据保护规划，合理安排游客流量，
明列依据与办理记录核对
-/
def check_f0a9db752601_32 : Rule :=
  ⟨"开发利用安顺屯堡文化遗产资源的经营者或者经营单位", .record, .plan, "根据保护规划", "合理安排游客流量"⟩
theorem rule_f0a9db752601_32 (e : Evidence) :
    review check_f0a9db752601_32 e = .matched ↔ confirmed check_f0a9db752601_32 e :=
  matched_iff check_f0a9db752601_32 e
example : tests check_f0a9db752601_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第十四条（节选）　居民委员会的选举按照《中华人民共和国城市居民委员会组织法》、《贵州省城市居民委员会选举办法》及国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_39e9a4982da2_14 : Rule :=
  ⟨"居民委员会的选举", .record, .rule, "按照《中华人民共和国城市居民委员会组织法》、《贵州省城市居民委员会选举办法》及国家和省有关规定", "执行"⟩
theorem rule_39e9a4982da2_14 (e : Evidence) :
    review check_39e9a4982da2_14 e = .matched ↔ confirmed check_39e9a4982da2_14 e :=
  matched_iff check_39e9a4982da2_14 e
example : tests check_39e9a4982da2_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十二条（节选）　归侨、归侨子女、华侨子女在本省报考普通高等学校时，按照国家和省人民政府的规定给予照顾。
明列依据与办理记录核对
-/
def check_a0ab15c35129_12 : Rule :=
  ⟨"归侨、归侨子女、华侨子女在本省报考普通高等学校时，", .record, .rule, "按照国家和省人民政府的规定", "给予照顾"⟩
theorem rule_a0ab15c35129_12 (e : Evidence) :
    review check_a0ab15c35129_12 e = .matched ↔ confirmed check_a0ab15c35129_12 e :=
  matched_iff check_a0ab15c35129_12 e
example : tests check_a0ab15c35129_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第十四条（节选）　村民委员会的选举按照《中华人民共和国村民委员会组织法》《贵州省村民委员会选举办法》及国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_9c33de8baf07_14 : Rule :=
  ⟨"村民委员会的选举", .record, .rule, "按照《中华人民共和国村民委员会组织法》《贵州省村民委员会选举办法》及国家和省有关规定", "执行"⟩
theorem rule_9c33de8baf07_14 (e : Evidence) :
    review check_9c33de8baf07_14 e = .matched ↔ confirmed check_9c33de8baf07_14 e :=
  matched_iff check_9c33de8baf07_14 e
example : tests check_9c33de8baf07_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第十八条（节选）　政务服务大厅和在线政务服务平台协同运行、融合发展,按照统一标准办理政务服务事项。
明列依据与办理记录核对
-/
def check_8c04426c8c57_18 : Rule :=
  ⟨"政务服务大厅和在线政务服务平台协同运行、融合发展,", .record, .standard, "按照统一标准", "办理政务服务事项"⟩
theorem rule_8c04426c8c57_18 (e : Evidence) :
    review check_8c04426c8c57_18 e = .matched ↔ confirmed check_8c04426c8c57_18 e :=
  matched_iff check_8c04426c8c57_18 e
example : tests check_8c04426c8c57_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第四十四条（节选）　教育、卫生健康、供水、供电、供气、供热、环境保护、公共交通等与人民群众利益密切相关的公共企事业单位开展数据共享开放活动，依照相关法律、法规和国务院、省有关主管部门或者机构的规定执行。
明列依据与办理记录核对
-/
def check_edf5d9e01731_44 : Rule :=
  ⟨"教育、卫生健康、供水、供电、供气、供热、环境保护、公共交通等与人民群众利益密切相关的公共企事业单位开展数据共享开放活动，", .record, .rule, "依照相关法律、法规和国务院、省有关主管部门或者机构的规定", "执行"⟩
theorem rule_edf5d9e01731_44 (e : Evidence) :
    review check_edf5d9e01731_44 e = .matched ↔ confirmed check_edf5d9e01731_44 e :=
  matched_iff check_edf5d9e01731_44 e
example : tests check_edf5d9e01731_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第八条（节选）　数据交易场所按照相关法律、法规以及国家和省的有关规定，制定交易规则、业务流程、登记结算、风险控制、重大事项监测与报告、信息披露、安全管理等制度，
明列依据与办理记录核对
-/
def check_10153274ecca_8 : Rule :=
  ⟨"数据交易场所", .record, .rule, "按照相关法律、法规以及国家和省的有关规定", "制定交易规则、业务流程、登记结算、风险控制、重大事项监测与报告、信息披露、安全管理等制度"⟩
theorem rule_10153274ecca_8 (e : Evidence) :
    review check_10153274ecca_8 e = .matched ↔ confirmed check_10153274ecca_8 e :=
  matched_iff check_10153274ecca_8 e
example : tests check_10153274ecca_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第七条（节选）　县级以上人民政府住房和城乡建设行政主管部门根据上一级人民政府的新型墙体材料发展规划，组织编制本行政区域的新型墙体材料发展规划，
明列依据与办理记录核对
-/
def check_4a6f1fae5f98_7 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设行政主管部门", .record, .plan, "根据上一级人民政府的新型墙体材料发展规划", "组织编制本行政区域的新型墙体材料发展规划"⟩
theorem rule_4a6f1fae5f98_7 (e : Evidence) :
    review check_4a6f1fae5f98_7 e = .matched ↔ confirmed check_4a6f1fae5f98_7 e :=
  matched_iff check_4a6f1fae5f98_7 e
example : tests check_4a6f1fae5f98_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第八条（节选）　档案行业组织依照法律、法规、规章及其章程的规定，加强行业自律，
明列依据与办理记录核对
-/
def check_97a7792f7b11_8 : Rule :=
  ⟨"档案行业组织", .record, .rule, "依照法律、法规、规章及其章程的规定", "加强行业自律"⟩
theorem rule_97a7792f7b11_8 (e : Evidence) :
    review check_97a7792f7b11_8 e = .matched ↔ confirmed check_97a7792f7b11_8 e :=
  matched_iff check_97a7792f7b11_8 e
example : tests check_97a7792f7b11_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第二十四条（节选）　森林林木林地的经营单位和自然保护区、风景名胜区、森林公园、地质公园、林场内景区景点的经营单位或者个人，应当按照林业主管部门的规定，建立森林防火责任制，
明列依据与办理记录核对
-/
def check_ac5a545a3520_24 : Rule :=
  ⟨"森林林木林地的经营单位和自然保护区、风景名胜区、森林公园、地质公园、林场内景区景点的经营单位或者个人，", .duty, .rule, "按照林业主管部门的规定", "建立森林防火责任制"⟩
theorem rule_ac5a545a3520_24 (e : Evidence) :
    review check_ac5a545a3520_24 e = .matched ↔ confirmed check_ac5a545a3520_24 e :=
  matched_iff check_ac5a545a3520_24 e
example : tests check_ac5a545a3520_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第三十七条（节选）　县级以上人民政府按照规定对招用就业困难残疾人、并与其签订劳动合同且缴纳了社会保险费的用人单位，
明列依据与办理记录核对
-/
def check_0cb752a9e8f6_37 : Rule :=
  ⟨"县级以上人民政府", .record, .rule, "按照规定", "对招用就业困难残疾人、并与其签订劳动合同且缴纳了社会保险费的用人单位"⟩
theorem rule_0cb752a9e8f6_37 (e : Evidence) :
    review check_0cb752a9e8f6_37 e = .matched ↔ confirmed check_0cb752a9e8f6_37 e :=
  matched_iff check_0cb752a9e8f6_37 e
example : tests check_0cb752a9e8f6_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第二十条（节选）　殡葬服务收费的项目及其标准，按照省人民政府价格主管部门的规定执行。
明列依据与办理记录核对
-/
def check_d2ece5196b79_20 : Rule :=
  ⟨"殡葬服务收费的项目及其标准，", .record, .rule, "按照省人民政府价格主管部门的规定", "执行"⟩
theorem rule_d2ece5196b79_20 (e : Evidence) :
    review check_d2ece5196b79_20 e = .matched ↔ confirmed check_d2ece5196b79_20 e :=
  matched_iff check_d2ece5196b79_20 e
example : tests check_d2ece5196b79_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第八条（节选）　工商业联合会发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，依照法律法规和章程规定，加强民营经济组织经营者思想政治建设，
明列依据与办理记录核对
-/
def check_8717252db81a_8 : Rule :=
  ⟨"工商业联合会发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，", .record, .rule, "依照法律法规和章程规定", "加强民营经济组织经营者思想政治建设"⟩
theorem rule_8717252db81a_8 (e : Evidence) :
    review check_8717252db81a_8 e = .matched ↔ confirmed check_8717252db81a_8 e :=
  matched_iff check_8717252db81a_8 e
example : tests check_8717252db81a_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第十九条（节选）　收费项目和标准按照省财政、价格主管部门的有关规定执行。
明列依据与办理记录核对
-/
def check_f284913e1242_19 : Rule :=
  ⟨"收费项目和标准", .record, .rule, "按照省财政、价格主管部门的有关规定", "执行"⟩
theorem rule_f284913e1242_19 (e : Evidence) :
    review check_f284913e1242_19 e = .matched ↔ confirmed check_f284913e1242_19 e :=
  matched_iff check_f284913e1242_19 e
example : tests check_f284913e1242_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第二十一条（节选）　挂牌督办的具体实施按照省人民政府的相关规定执行。
明列依据与办理记录核对
-/
def check_065fd24002b8_21 : Rule :=
  ⟨"挂牌督办的具体实施", .record, .rule, "按照省人民政府的相关规定", "执行"⟩
theorem rule_065fd24002b8_21 (e : Evidence) :
    review check_065fd24002b8_21 e = .matched ↔ confirmed check_065fd24002b8_21 e :=
  matched_iff check_065fd24002b8_21 e
example : tests check_065fd24002b8_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第十三条（节选）　异地用血者，持以上证件及用血交费票据到献血所在地的献血办公室按照有关规定办理报销手续。
明列依据与办理记录核对
-/
def check_fc22918bcd9f_13 : Rule :=
  ⟨"异地用血者，持以上证件及用血交费票据到献血所在地的献血办公室", .record, .rule, "按照有关规定", "办理报销手续"⟩
theorem rule_fc22918bcd9f_13 (e : Evidence) :
    review check_fc22918bcd9f_13 e = .matched ↔ confirmed check_fc22918bcd9f_13 e :=
  matched_iff check_fc22918bcd9f_13 e
example : tests check_fc22918bcd9f_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第二十条（节选）　工会、共青团、妇联、残联、工商联、法学会等群团组织按照各自职责，做好矛盾纠纷多元化解工作。
明列依据与办理记录核对
-/
def check_5c30ecbae853_20 : Rule :=
  ⟨"工会、共青团、妇联、残联、工商联、法学会等群团组织", .record, .division, "按照各自职责", "做好矛盾纠纷多元化解工作"⟩
theorem rule_5c30ecbae853_20 (e : Evidence) :
    review check_5c30ecbae853_20 e = .matched ↔ confirmed check_5c30ecbae853_20 e :=
  matched_iff check_5c30ecbae853_20 e
example : tests check_5c30ecbae853_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第十九条（节选）　各级财政安排的科技资金，按照有关规定，采取拨款、贷款贴息等方式专款专用。
明列依据与办理记录核对
-/
def check_4f9d5559754f_19 : Rule :=
  ⟨"各级财政安排的科技资金，", .record, .rule, "按照有关规定", "采取拨款、贷款贴息等方式专款专用"⟩
theorem rule_4f9d5559754f_19 (e : Evidence) :
    review check_4f9d5559754f_19 e = .matched ↔ confirmed check_4f9d5559754f_19 e :=
  matched_iff check_4f9d5559754f_19 e
example : tests check_4f9d5559754f_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第二十九条（节选）　县级以上人民政府统计机构、有关部门统计机构的设置与统计人员的配备，按照法律、法规以及国家有关规定执行。
明列依据与办理记录核对
-/
def check_5cb2b48239ab_29 : Rule :=
  ⟨"县级以上人民政府统计机构、有关部门统计机构的设置与统计人员的配备，", .record, .rule, "按照法律、法规以及国家有关规定", "执行"⟩
theorem rule_5cb2b48239ab_29 (e : Evidence) :
    review check_5cb2b48239ab_29 e = .matched ↔ confirmed check_5cb2b48239ab_29 e :=
  matched_iff check_5cb2b48239ab_29 e
example : tests check_5cb2b48239ab_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第二十三条（节选）　按照国家规定提取的绿化费和育林费，
明列依据与办理记录核对
-/
def check_e9f8a6ff89a5_23 : Rule :=
  ⟨"", .record, .rule, "按照国家规定", "提取的绿化费和育林费"⟩
theorem rule_e9f8a6ff89a5_23 (e : Evidence) :
    review check_e9f8a6ff89a5_23 e = .matched ↔ confirmed check_e9f8a6ff89a5_23 e :=
  matched_iff check_e9f8a6ff89a5_23 e
example : tests check_e9f8a6ff89a5_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第十二条（节选）　省人民政府工业、能源等有关主管部门按照国家公布的淘汰用能产品、设备和生产工艺目录及实施方案要求，制定年度淘汰计划，
明列依据与办理记录核对
-/
def check_ff441e9bcb99_12 : Rule :=
  ⟨"省人民政府工业、能源等有关主管部门", .record, .requirement, "按照国家公布的淘汰用能产品、设备和生产工艺目录及实施方案要求", "制定年度淘汰计划"⟩
theorem rule_ff441e9bcb99_12 (e : Evidence) :
    review check_ff441e9bcb99_12 e = .matched ↔ confirmed check_ff441e9bcb99_12 e :=
  matched_iff check_ff441e9bcb99_12 e
example : tests check_ff441e9bcb99_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第三十二条（节选）　公共机构按照国家和省有关规定，组织实施能源资源消耗统计、能源审计、能效公示、既有办公建筑节能改造等工作，
明列依据与办理记录核对
-/
def check_ff441e9bcb99_32 : Rule :=
  ⟨"公共机构", .record, .rule, "按照国家和省有关规定", "组织实施能源资源消耗统计、能源审计、能效公示、既有办公建筑节能改造等工作"⟩
theorem rule_ff441e9bcb99_32 (e : Evidence) :
    review check_ff441e9bcb99_32 e = .matched ↔ confirmed check_ff441e9bcb99_32 e :=
  matched_iff check_ff441e9bcb99_32 e
example : tests check_ff441e9bcb99_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第十八条（节选）　省人民政府长征国家文化公园主管部门、发展改革、自然资源、住房城乡建设等有关部门和史志研究机构按照职责分工，组织开展长征国家文化公园建设项目、重要基础设施和产业布局相关规划等的评估、分析、论证等工作。
明列依据与办理记录核对
-/
def check_19b0f537fac5_18 : Rule :=
  ⟨"省人民政府长征国家文化公园主管部门、发展改革、自然资源、住房城乡建设等有关部门和史志研究机构", .record, .division, "按照职责分工", "组织开展长征国家文化公园建设项目、重要基础设施和产业布局相关规划等的评估、分析、论证等工作"⟩
theorem rule_19b0f537fac5_18 (e : Evidence) :
    review check_19b0f537fac5_18 e = .matched ↔ confirmed check_19b0f537fac5_18 e :=
  matched_iff check_19b0f537fac5_18 e
example : tests check_19b0f537fac5_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第二十六条（节选）　长征国家文化公园内新建、改建、扩建纪念设施的，按照规定办理审批手续，
明列依据与办理记录核对
-/
def check_19b0f537fac5_26 : Rule :=
  ⟨"长征国家文化公园内新建、改建、扩建纪念设施的，", .record, .rule, "按照规定", "办理审批手续"⟩
theorem rule_19b0f537fac5_26 (e : Evidence) :
    review check_19b0f537fac5_26 e = .matched ↔ confirmed check_19b0f537fac5_26 e :=
  matched_iff check_19b0f537fac5_26 e
example : tests check_19b0f537fac5_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第五十条（节选）　本条例施行前在风景名胜区内已经取得的项目经营权，依照有关法律、法规和国家规定处理。
明列依据与办理记录核对
-/
def check_5398ec2875e1_50 : Rule :=
  ⟨"本条例施行前在风景名胜区内已经取得的项目经营权，", .record, .rule, "依照有关法律、法规和国家规定", "处理"⟩
theorem rule_5398ec2875e1_50 (e : Evidence) :
    review check_5398ec2875e1_50 e = .matched ↔ confirmed check_5398ec2875e1_50 e :=
  matched_iff check_5398ec2875e1_50 e
example : tests check_5398ec2875e1_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第二十八条（节选）　高速公路弯道内侧建筑控制区范围根据安全视距等要求确定。
明列依据与办理记录核对
-/
def check_286b61528f3a_28 : Rule :=
  ⟨"高速公路弯道内侧建筑控制区范围", .record, .requirement, "根据安全视距等要求", "确定"⟩
theorem rule_286b61528f3a_28 (e : Evidence) :
    review check_286b61528f3a_28 e = .matched ↔ confirmed check_286b61528f3a_28 e :=
  matched_iff check_286b61528f3a_28 e
example : tests check_286b61528f3a_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
