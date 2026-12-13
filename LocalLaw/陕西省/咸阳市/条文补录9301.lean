import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第二十一条（节选）　对规范性文件进行审查，发现存在下列明显不适当情形的，应当提出意见：（一）明显违背社会主义核心价值观和公序良俗；（二）对公民、法人或者其他组织的权利义务的规定明显不合理；（三）采取的措施与其目的不符合比例原则；（四）因现实情况发生重大变化而不宜继续施行；（五）其他明显不适当的情形。
按项核对办理要求
-/
def check_3d27038124b3_21 : Rule :=
  ⟨"对规范性文件进行审查，发现存在下列明显不适当情形的，应当提出意见：", .duty, ["明显违背社会主义核心价值观和公序良俗", "对公民、法人或者其他组织的权利义务的规定明显不合理", "采取的措施与其目的不符合比例原则", "因现实情况发生重大变化而不宜继续施行", "其他明显不适当的情形"]⟩
theorem rule_3d27038124b3_21 (i : Nat) (e : Evidence) :
    review check_3d27038124b3_21 i e = positive check_3d27038124b3_21.mode ↔
    e.scope check_3d27038124b3_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d27038124b3_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d27038124b3_21 i e
example : tests check_3d27038124b3_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第二十四条（节选）　制定机关未按照审查意见或者处理计划对规范性文件予以修改、废止的，备案审查机构应当依法向常委会主任会议提出下列议案、建议，由常委会主任会议决定提请常委会审议决定：（一）要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善，或者要求制定机关进行清理；（三）依法予以撤销；（四）依法作出解释。
按项核对办理要求
-/
def check_3d27038124b3_24 : Rule :=
  ⟨"制定机关未按照审查意见或者处理计划对规范性文件予以修改、废止的，备案审查机构应当依法向常委会主任会议提出下列议案、建议，由常委会主任会议决定提请常委会审议决定：", .duty, ["要求制定机关限期修改或者废止", "要求制定机关自行修改完善，或者要求制定机关进行清理", "依法予以撤销", "依法作出解释"]⟩
theorem rule_3d27038124b3_24 (i : Nat) (e : Evidence) :
    review check_3d27038124b3_24 i e = positive check_3d27038124b3_24.mode ↔
    e.scope check_3d27038124b3_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d27038124b3_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d27038124b3_24 i e
example : tests check_3d27038124b3_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第八条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会职权的事项；（三）本市行政区域内特别重大事项。
按项核对地方立法事项
-/
def check_6cb0dcf265d9_8 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会职权的事项", "本市行政区域内特别重大事项"]⟩
theorem rule_6cb0dcf265d9_8 (i : Nat) (e : Evidence) :
    review check_6cb0dcf265d9_8 i e = positive check_6cb0dcf265d9_8.mode ↔
    e.scope check_6cb0dcf265d9_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6cb0dcf265d9_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6cb0dcf265d9_8 i e
example : tests check_6cb0dcf265d9_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三十九条（节选）　市、县（市、区）有关部门按照下列规定履行扬尘污染防治监督管理职责：（一）住房与城乡建设主管部门负责房屋建筑和市政工程施工活动、预拌混凝土和预拌砂浆生产活动扬尘污染防治的监督管理工作；（二）城市管理执法部门负责市政公用设施、城市道路清扫保洁、拆迁工程、渣土场、渣土运输等扬尘污染防治的监督管理工作；（三）自然资源主管部门负责违法用地建筑物、构筑物拆除工程、矿产资源开发利用和矿山地质环境治理以及违法取土场等扬尘污染防治的监督管理工作；（四）市交通运输主管部门负责公路扬尘污染防治的监督管理工作，市级公路管理机构负责国道、省级公路除城镇过境段以外的公路扬尘污染防治工作，各县（市、区）交通运输主管部门负责辖区县级公路扬尘污染防治工作，镇人民政府负责乡村级公路的扬尘污染防治工作；（五）水利部门负责水利工程施工活动以及河道管理范围内砂场扬尘污染防治的监督管理工作；（六）生态环境主管部门负责工业企业物料堆场扬尘污染防治的监督管理工作。
按项核对办理规定
-/
def check_56768805f4ca_39 : Rule :=
  ⟨"市、县（市、区）有关部门按照下列规定履行扬尘污染防治监督管理职责：", .standard, ["住房与城乡建设主管部门负责房屋建筑和市政工程施工活动、预拌混凝土和预拌砂浆生产活动扬尘污染防治的监督管理工作", "城市管理执法部门负责市政公用设施、城市道路清扫保洁、拆迁工程、渣土场、渣土运输等扬尘污染防治的监督管理工作", "自然资源主管部门负责违法用地建筑物、构筑物拆除工程、矿产资源开发利用和矿山地质环境治理以及违法取土场等扬尘污染防治的监督管理工作", "市交通运输主管部门负责公路扬尘污染防治的监督管理工作，市级公路管理机构负责国道、省级公路除城镇过境段以外的公路扬尘污染防治工作，各县（市、区）交通运输主管部门负责辖区县级公路扬尘污染防治工作，镇人民政府负责乡村级公路的扬尘污染防治工作", "水利部门负责水利工程施工活动以及河道管理范围内砂场扬尘污染防治的监督管理工作", "生态环境主管部门负责工业企业物料堆场扬尘污染防治的监督管理工作"]⟩
theorem rule_56768805f4ca_39 (i : Nat) (e : Evidence) :
    review check_56768805f4ca_39 i e = positive check_56768805f4ca_39.mode ↔
    e.scope check_56768805f4ca_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_56768805f4ca_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_56768805f4ca_39 i e
example : tests check_56768805f4ca_39 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
