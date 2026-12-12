import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第六条（节选）　市、县级人民政府及其有关部门以及广播、电视、报刊、网站等信息传播媒体，应当通过多种形式，开展依法养犬、文明养犬、预防狂犬病、遵守社会公德的宣传教育，
明示途径核对
-/
def check_3d12b3eb342e_6 : Rule := ⟨"市、县级人民政府及其有关部门以及广播、电视、报刊、网站等信息传播媒体，", .means, "通过", "多种形式", "开展依法养犬、文明养犬、预防狂犬病、遵守社会公德的宣传教育"⟩
theorem rule_3d12b3eb342e_6 (e : Evidence) :
    review check_3d12b3eb342e_6 e = .met ↔ fulfilled check_3d12b3eb342e_6 e :=
  met_iff check_3d12b3eb342e_6 e
example : tests check_3d12b3eb342e_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第三十九条（节选）　市、县（区）应当按照社区规模、人口密度、服务半径、居（村）民结构、辖区单位数量等因素，合理确定社区工作者数量。
遵照依据核对
-/
def check_81363e7a7b78_39 : Rule := ⟨"市、县（区）", .source, "按照", "社区规模、人口密度、服务半径、居（村）民结构、辖区单位数量等因素", "合理确定社区工作者数量"⟩
theorem rule_81363e7a7b78_39 (e : Evidence) :
    review check_81363e7a7b78_39 e = .met ↔ fulfilled check_81363e7a7b78_39 e :=
  met_iff check_81363e7a7b78_39 e
example : tests check_81363e7a7b78_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第十条（节选）　确因公共利益需要调整的，应当按照法定审批程序报批，
遵照依据核对
-/
def check_d5bbabc1c327_10 : Rule := ⟨"确因公共利益需要调整的，", .source, "按照", "法定审批程序", "报批"⟩
theorem rule_d5bbabc1c327_10 (e : Evidence) :
    review check_d5bbabc1c327_10 e = .met ↔ fulfilled check_d5bbabc1c327_10 e :=
  met_iff check_d5bbabc1c327_10 e
example : tests check_d5bbabc1c327_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第二十七条（节选）　市、县人民政府生态环境、水行政部门应当按照各自职责，定期监测水源，
遵照依据核对
-/
def check_84ac870ae1df_27 : Rule := ⟨"市、县人民政府生态环境、水行政部门", .source, "按照", "各自职责", "定期监测水源"⟩
theorem rule_84ac870ae1df_27 (e : Evidence) :
    review check_84ac870ae1df_27 e = .met ↔ fulfilled check_84ac870ae1df_27 e :=
  met_iff check_84ac870ae1df_27 e
example : tests check_84ac870ae1df_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第七条（节选）　柞蚕产业发展规划应当与国土空间规划、林地保护利用规划、生态环境保护规划、水土保持规划等相衔接。
衔接关系核对
-/
def check_70e8aa592c56_7 : Rule := ⟨"柞蚕产业发展规划", .relation, "与", "国土空间规划、林地保护利用规划、生态环境保护规划、水土保持规划等", "相衔接"⟩
theorem rule_70e8aa592c56_7 (e : Evidence) :
    review check_70e8aa592c56_7 e = .met ↔ fulfilled check_70e8aa592c56_7 e :=
  met_iff check_70e8aa592c56_7 e
example : tests check_70e8aa592c56_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
