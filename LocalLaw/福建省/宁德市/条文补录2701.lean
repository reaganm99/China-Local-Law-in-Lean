import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第十一条（节选）　市人民政府拟提请常务委员会会议审议的立法项目应当与常务委员会立法规划、年度立法计划相衔接。
衔接关系核对
-/
def check_be098a8d2e5b_11 : Rule := ⟨"市人民政府拟提请常务委员会会议审议的立法项目", .relation, "与", "常务委员会立法规划、年度立法计划", "相衔接"⟩
theorem rule_be098a8d2e5b_11 (e : Evidence) :
    review check_be098a8d2e5b_11 e = .met ↔ fulfilled check_be098a8d2e5b_11 e :=
  met_iff check_be098a8d2e5b_11 e
example : tests check_be098a8d2e5b_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二十条（节选）　文化娱乐、体育、餐饮等场所（包括音乐餐吧、酒吧）的经营管理者应当采取有效措施，包括加装隔音降噪装置、减少室外歌舞活动、夜间营业期间关闭扩音设备或调低音量等，
明示途径核对
-/
def check_b1ed619d3fc4_20 : Rule := ⟨"文化娱乐、体育、餐饮等场所（包括音乐餐吧、酒吧）的经营管理者", .means, "采取", "有效措施", "包括加装隔音降噪装置、减少室外歌舞活动、夜间营业期间关闭扩音设备或调低音量等"⟩
theorem rule_b1ed619d3fc4_20 (e : Evidence) :
    review check_b1ed619d3fc4_20 e = .met ↔ fulfilled check_b1ed619d3fc4_20 e :=
  met_iff check_b1ed619d3fc4_20 e
example : tests check_b1ed619d3fc4_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二十八条（节选）　物业服务人从事树木草坪修剪、设施维护维修，应当采取降低噪声、调整作业时间等有效措施，防止干扰他人正常生活。
明示途径核对
-/
def check_b1ed619d3fc4_28 : Rule := ⟨"物业服务人从事树木草坪修剪、设施维护维修，", .means, "采取", "降低噪声、调整作业时间等有效措施", "防止干扰他人正常生活"⟩
theorem rule_b1ed619d3fc4_28 (e : Evidence) :
    review check_b1ed619d3fc4_28 e = .met ↔ fulfilled check_b1ed619d3fc4_28 e :=
  met_iff check_b1ed619d3fc4_28 e
example : tests check_b1ed619d3fc4_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第三十七条（节选）　机关、团体、部队、企事业单位和居民应当按照当地爱国卫生组织的统一安排，定期开展蚊子、苍蝇、老鼠、蟑螂消杀及孳生地清除活动。
遵照依据核对
-/
def check_1afae8ff2aa6_37 : Rule := ⟨"机关、团体、部队、企事业单位和居民", .source, "按照", "当地爱国卫生组织的统一安排", "定期开展蚊子、苍蝇、老鼠、蟑螂消杀及孳生地清除活动"⟩
theorem rule_1afae8ff2aa6_37 (e : Evidence) :
    review check_1afae8ff2aa6_37 e = .met ↔ fulfilled check_1afae8ff2aa6_37 e :=
  met_iff check_1afae8ff2aa6_37 e
example : tests check_1afae8ff2aa6_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第十一条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会以及其他社会组织应当结合行业特点和特定群体的法律需求，因地制宜开展经常性的法治宣传教育，
结合情形核对
-/
def check_cc412dd96e5b_11 : Rule := ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会以及其他社会组织", .circumstance, "结合", "行业特点和特定群体的法律需求", "因地制宜开展经常性的法治宣传教育"⟩
theorem rule_cc412dd96e5b_11 (e : Evidence) :
    review check_cc412dd96e5b_11 e = .met ↔ fulfilled check_cc412dd96e5b_11 e :=
  met_iff check_cc412dd96e5b_11 e
example : tests check_cc412dd96e5b_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第二十七条（节选）　市、县（市、区）人民代表大会常务委员会应当通过听取和审议专项工作报告、开展执法检查、询问等方式，对同级人民政府、人民法院、人民检察院履行矛盾纠纷多元化解工作职责情况进行监督。
明示途径核对
-/
def check_cc412dd96e5b_27 : Rule := ⟨"市、县（市、区）人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、开展执法检查、询问等方式", "对同级人民政府、人民法院、人民检察院履行矛盾纠纷多元化解工作职责情况进行监督"⟩
theorem rule_cc412dd96e5b_27 (e : Evidence) :
    review check_cc412dd96e5b_27 e = .met ↔ fulfilled check_cc412dd96e5b_27 e :=
  met_iff check_cc412dd96e5b_27 e
example : tests check_cc412dd96e5b_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第三十一条（节选）　市、相关县（区）人民政府有关主管部门应当采取措施保护流域内自然地貌和文化遗存。
明示途径核对
-/
def check_7d4f54d272e5_31 : Rule := ⟨"市、相关县（区）人民政府有关主管部门", .means, "采取", "措施", "保护流域内自然地貌和文化遗存"⟩
theorem rule_7d4f54d272e5_31 (e : Evidence) :
    review check_7d4f54d272e5_31 e = .met ↔ fulfilled check_7d4f54d272e5_31 e :=
  met_iff check_7d4f54d272e5_31 e
example : tests check_7d4f54d272e5_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第九条（节选）　饮用水水源地选址应当与水功能区划、水环境功能区划相衔接，
衔接关系核对
-/
def check_d7fa16089cf9_9 : Rule := ⟨"饮用水水源地选址", .relation, "与", "水功能区划、水环境功能区划", "相衔接"⟩
theorem rule_d7fa16089cf9_9 (e : Evidence) :
    review check_d7fa16089cf9_9 e = .met ↔ fulfilled check_d7fa16089cf9_9 e :=
  met_iff check_d7fa16089cf9_9 e
example : tests check_d7fa16089cf9_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
