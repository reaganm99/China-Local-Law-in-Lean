import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三十条（节选）　开发区内的资源、市场、产业实行开放，企业或个人可以采用合作、合资、独资等形式进行开发利用，但法律法规另有规定的除外。
选择分支的明文例外
-/
def check_71aceb39468a_30 : Rule :=
  ⟨"开发区内的资源、市场、产业实行开放，企业或个人可以采用合作、合资、独资等形式进行开发利用，但法律法规另有规定的除外。", "开发区内的资源、市场、产业实行开放，企业或个人可以采用合作、合资、独资等形式进行开发利用", "法律法规另有规定的", .option⟩
theorem rule_71aceb39468a_30 (e : Evidence) :
    (review check_71aceb39468a_30 e = .setAside ↔ e.generalCase check_71aceb39468a_30.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_71aceb39468a_30.exception = .yes) ∧
    (e.generalCase check_71aceb39468a_30.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_71aceb39468a_30.exception = .no → review check_71aceb39468a_30 e = active check_71aceb39468a_30 e) :=
  ⟨exception_iff check_71aceb39468a_30 e, ordinary check_71aceb39468a_30 e⟩
example : tests check_71aceb39468a_30 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第十三条（节选）　除法律、行政法规另有规定外，经营许可事项不得作为经营主体登记的前置条件。
禁止分支的明文例外
-/
def check_a23cba3fdac8_13 : Rule :=
  ⟨"除法律、行政法规另有规定外，经营许可事项不得作为经营主体登记的前置条件。", "经营许可事项不得作为经营主体登记的前置条件", "法律、行政法规另有规定", .ban⟩
theorem rule_a23cba3fdac8_13 (e : Evidence) :
    (review check_a23cba3fdac8_13 e = .setAside ↔ e.generalCase check_a23cba3fdac8_13.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a23cba3fdac8_13.exception = .yes) ∧
    (e.generalCase check_a23cba3fdac8_13.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a23cba3fdac8_13.exception = .no → review check_a23cba3fdac8_13 e = active check_a23cba3fdac8_13 e) :=
  ⟨exception_iff check_a23cba3fdac8_13 e, ordinary check_a23cba3fdac8_13 e⟩
example : tests check_a23cba3fdac8_13 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十三条（节选）　采取普遍停产、停业等措施的，应当提前书面通知经营主体或者向社会公告，但法律、行政法规另有规定的除外。
义务分支的明文例外
-/
def check_a23cba3fdac8_53 : Rule :=
  ⟨"采取普遍停产、停业等措施的，应当提前书面通知经营主体或者向社会公告，但法律、行政法规另有规定的除外。", "采取普遍停产、停业等措施的，应当提前书面通知经营主体或者向社会公告", "法律、行政法规另有规定的", .duty⟩
theorem rule_a23cba3fdac8_53 (e : Evidence) :
    (review check_a23cba3fdac8_53 e = .setAside ↔ e.generalCase check_a23cba3fdac8_53.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a23cba3fdac8_53.exception = .yes) ∧
    (e.generalCase check_a23cba3fdac8_53.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a23cba3fdac8_53.exception = .no → review check_a23cba3fdac8_53 e = active check_a23cba3fdac8_53 e) :=
  ⟨exception_iff check_a23cba3fdac8_53 e, ordinary check_a23cba3fdac8_53 e⟩
example : tests check_a23cba3fdac8_53 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十九条（节选）　记录可以采取笔记、录音、录像、拍照等方式，法律、法规、规章另有规定的除外。
选择分支的明文例外
-/
def check_4a59f2d6ac94_39 : Rule :=
  ⟨"记录可以采取笔记、录音、录像、拍照等方式，法律、法规、规章另有规定的除外。", "记录可以采取笔记、录音、录像、拍照等方式", "法律、法规、规章另有规定的", .option⟩
theorem rule_4a59f2d6ac94_39 (e : Evidence) :
    (review check_4a59f2d6ac94_39 e = .setAside ↔ e.generalCase check_4a59f2d6ac94_39.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_4a59f2d6ac94_39.exception = .yes) ∧
    (e.generalCase check_4a59f2d6ac94_39.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_4a59f2d6ac94_39.exception = .no → review check_4a59f2d6ac94_39 e = active check_4a59f2d6ac94_39 e) :=
  ⟨exception_iff check_4a59f2d6ac94_39 e, ordinary check_4a59f2d6ac94_39 e⟩
example : tests check_4a59f2d6ac94_39 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十六条（节选）　除由当地人民政府组织的联合检查和发现有违法嫌疑需依法及时调查的外，对同一市场实施监督检查一年不得超过两次。
禁止分支的明文例外
-/
def check_d1a373923578_36 : Rule :=
  ⟨"除由当地人民政府组织的联合检查和发现有违法嫌疑需依法及时调查的外，对同一市场实施监督检查一年不得超过两次。", "对同一市场实施监督检查一年不得超过两次", "由当地人民政府组织的联合检查和发现有违法嫌疑需依法及时调查的", .ban⟩
theorem rule_d1a373923578_36 (e : Evidence) :
    (review check_d1a373923578_36 e = .setAside ↔ e.generalCase check_d1a373923578_36.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d1a373923578_36.exception = .yes) ∧
    (e.generalCase check_d1a373923578_36.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d1a373923578_36.exception = .no → review check_d1a373923578_36 e = active check_d1a373923578_36 e) :=
  ⟨exception_iff check_d1a373923578_36 e, ordinary check_d1a373923578_36 e⟩
example : tests check_d1a373923578_36 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十条（节选）　除生活用水外，严禁在胡杨林林区内新凿井取水。
禁止分支的明文例外
-/
def check_8786994bacf9_20 : Rule :=
  ⟨"除生活用水外，严禁在胡杨林林区内新凿井取水。", "严禁在胡杨林林区内新凿井取水", "生活用水", .ban⟩
theorem rule_8786994bacf9_20 (e : Evidence) :
    (review check_8786994bacf9_20 e = .setAside ↔ e.generalCase check_8786994bacf9_20.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_8786994bacf9_20.exception = .yes) ∧
    (e.generalCase check_8786994bacf9_20.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_8786994bacf9_20.exception = .no → review check_8786994bacf9_20 e = active check_8786994bacf9_20 e) :=
  ⟨exception_iff check_8786994bacf9_20 e, ordinary check_8786994bacf9_20 e⟩
example : tests check_8786994bacf9_20 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十一条（节选）　除宗教团体、宗教院校、宗教活动场所外，任何组织或者个人不得进行讲经、布道、传教及相关活动。
禁止分支的明文例外
-/
def check_bffa01816302_41 : Rule :=
  ⟨"除宗教团体、宗教院校、宗教活动场所外，任何组织或者个人不得进行讲经、布道、传教及相关活动。", "任何组织或者个人不得进行讲经、布道、传教及相关活动", "宗教团体、宗教院校、宗教活动场所", .ban⟩
theorem rule_bffa01816302_41 (e : Evidence) :
    (review check_bffa01816302_41 e = .setAside ↔ e.generalCase check_bffa01816302_41.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_bffa01816302_41.exception = .yes) ∧
    (e.generalCase check_bffa01816302_41.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_bffa01816302_41.exception = .no → review check_bffa01816302_41 e = active check_bffa01816302_41 e) :=
  ⟨exception_iff check_bffa01816302_41 e, ordinary check_bffa01816302_41 e⟩
example : tests check_bffa01816302_41 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第五十一条（节选）　除法律法规另有规定外，任何单位和个人不得强制或者变相强制中小企业停业、停产或者参加各类培训、达标、评比、考核、演练等活动。
禁止分支的明文例外
-/
def check_161f631e2ab9_51 : Rule :=
  ⟨"除法律法规另有规定外，任何单位和个人不得强制或者变相强制中小企业停业、停产或者参加各类培训、达标、评比、考核、演练等活动。", "任何单位和个人不得强制或者变相强制中小企业停业、停产或者参加各类培训、达标、评比、考核、演练等活动", "法律法规另有规定", .ban⟩
theorem rule_161f631e2ab9_51 (e : Evidence) :
    (review check_161f631e2ab9_51 e = .setAside ↔ e.generalCase check_161f631e2ab9_51.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_161f631e2ab9_51.exception = .yes) ∧
    (e.generalCase check_161f631e2ab9_51.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_161f631e2ab9_51.exception = .no → review check_161f631e2ab9_51 e = active check_161f631e2ab9_51 e) :=
  ⟨exception_iff check_161f631e2ab9_51 e, ordinary check_161f631e2ab9_51 e⟩
example : tests check_161f631e2ab9_51 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第二十二条（节选）　复核决定应当在国家规定期限内作出，另有约定的除外。
义务分支的明文例外
-/
def check_597bb242d9a8_22 : Rule :=
  ⟨"复核决定应当在国家规定期限内作出，另有约定的除外。", "复核决定应当在国家规定期限内作出", "另有约定的", .duty⟩
theorem rule_597bb242d9a8_22 (e : Evidence) :
    (review check_597bb242d9a8_22 e = .setAside ↔ e.generalCase check_597bb242d9a8_22.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_597bb242d9a8_22.exception = .yes) ∧
    (e.generalCase check_597bb242d9a8_22.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_597bb242d9a8_22.exception = .no → review check_597bb242d9a8_22 e = active check_597bb242d9a8_22 e) :=
  ⟨exception_iff check_597bb242d9a8_22 e, ordinary check_597bb242d9a8_22 e⟩
example : tests check_597bb242d9a8_22 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
