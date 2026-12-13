import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第二十条（节选）　任何人不得携带犬只进入下列区域：（一）本规定第十七条第一项确定的禁止养犬场所；（二）重点管理区内的体育场馆、博物馆、图书馆、科技馆、展览馆、影剧院等公共文化体育活动场馆；（三）候车（船）室，出租汽车以外的公共交通工具；（四）公园、广场、城市绿道、公共绿地、海水浴场、景区景点中明确禁止携带犬只进入的区域；（五）其他设有犬只禁入标识的公共场所。
按项核对明列禁止
-/
def check_e51e5c80cafb_20 : Rule :=
  ⟨"任何人不得携带犬只进入下列区域：", .ban, ["本规定第十七条第一项确定的禁止养犬场所", "重点管理区内的体育场馆、博物馆、图书馆、科技馆、展览馆、影剧院等公共文化体育活动场馆", "候车（船）室，出租汽车以外的公共交通工具", "公园、广场、城市绿道、公共绿地、海水浴场、景区景点中明确禁止携带犬只进入的区域", "其他设有犬只禁入标识的公共场所"]⟩
theorem rule_e51e5c80cafb_20 (i : Nat) (e : Evidence) :
    review check_e51e5c80cafb_20 i e = positive check_e51e5c80cafb_20.mode ↔
    e.scope check_e51e5c80cafb_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e51e5c80cafb_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e51e5c80cafb_20 i e
example : tests check_e51e5c80cafb_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第十三条（节选）　本条例规定的不需要备案建筑垃圾处理方案的建设工程产生的建筑垃圾，施工单位或者业主应当按照下列规定处置：（一）实行物业管理的，委托物业服务企业或者其他管理人通过取得建筑垃圾运输许可的运输企业或者个人处置；（二）未实行物业管理的，委托取得建筑垃圾运输许可的运输企业或者个人处置。
按项核对办理要求
-/
def check_896600d8b3fc_13 : Rule :=
  ⟨"本条例规定的不需要备案建筑垃圾处理方案的建设工程产生的建筑垃圾，施工单位或者业主应当按照下列规定处置：", .duty, ["实行物业管理的，委托物业服务企业或者其他管理人通过取得建筑垃圾运输许可的运输企业或者个人处置", "未实行物业管理的，委托取得建筑垃圾运输许可的运输企业或者个人处置"]⟩
theorem rule_896600d8b3fc_13 (i : Nat) (e : Evidence) :
    review check_896600d8b3fc_13 i e = positive check_896600d8b3fc_13.mode ↔
    e.scope check_896600d8b3fc_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_896600d8b3fc_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_896600d8b3fc_13 i e
example : tests check_896600d8b3fc_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第十条（节选）　下列区域应当列为严格保护区域：（一）自然保护区；（二）水产种质资源保护区的核心区；（三）海滨风景名胜区的核心景区、历史人文遗迹；（四）珍稀、濒危物种集中分布区域，红树林、珊瑚礁、海草床等生态敏感区；（五）重要滨海湿地、候鸟栖息地、重要河口；（六）具有特殊风貌保护价值的优质沙滩、基岩海岸集中区域;（七）其他自然形态保持完好、生态功能与资源价值显著的区域。
按项核对办理要求
-/
def check_dde4cba85065_10 : Rule :=
  ⟨"下列区域应当列为严格保护区域：", .duty, ["自然保护区", "水产种质资源保护区的核心区", "海滨风景名胜区的核心景区、历史人文遗迹", "珍稀、濒危物种集中分布区域，红树林、珊瑚礁、海草床等生态敏感区", "重要滨海湿地、候鸟栖息地、重要河口", "具有特殊风貌保护价值的优质沙滩、基岩海岸集中区域", "其他自然形态保持完好、生态功能与资源价值显著的区域"]⟩
theorem rule_dde4cba85065_10 (i : Nat) (e : Evidence) :
    review check_dde4cba85065_10 i e = positive check_dde4cba85065_10.mode ↔
    e.scope check_dde4cba85065_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dde4cba85065_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dde4cba85065_10 i e
example : tests check_dde4cba85065_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第十一条（节选）　下列区域应当列为限制开发区域：（一）传统渔场、海水养殖区等重要渔业水域；（二）海岸侵蚀岸段和生态脆弱自然岸段；（三）其他自然形态保持基本完整、生态功能与资源价值较好、开发利用程度较低的区域。
按项核对办理要求
-/
def check_dde4cba85065_11 : Rule :=
  ⟨"下列区域应当列为限制开发区域：", .duty, ["传统渔场、海水养殖区等重要渔业水域", "海岸侵蚀岸段和生态脆弱自然岸段", "其他自然形态保持基本完整、生态功能与资源价值较好、开发利用程度较低的区域"]⟩
theorem rule_dde4cba85065_11 (i : Nat) (e : Evidence) :
    review check_dde4cba85065_11 i e = positive check_dde4cba85065_11.mode ↔
    e.scope check_dde4cba85065_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dde4cba85065_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dde4cba85065_11 i e
example : tests check_dde4cba85065_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
