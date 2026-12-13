import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二十二条（节选）　自贸试验区应当依法放宽外商投资领域，实行高水平投资自由化便利化政策，营造稳定、透明、可预期和公平竞争的市场环境。
义务限定核对·依据或标准
-/
def check_9698b9dfea35_22 : Rule :=
  ⟨"自贸试验区应当", .basis, "依法放宽外商投资领域，实行高水平投资自由化便利化政策，营造稳定、透明、可预期和公平竞争的市场环境"⟩
theorem rule_9698b9dfea35_22 (e : Evidence) :
    (review check_9698b9dfea35_22 e = .matched ↔
      e.scope check_9698b9dfea35_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_9698b9dfea35_22.conduct = .yes ∧ e.qualification check_9698b9dfea35_22.aspect check_9698b9dfea35_22.conduct = .yes) ∧
    (review check_9698b9dfea35_22 e = .wrongQualification ↔
      e.scope check_9698b9dfea35_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_9698b9dfea35_22.conduct = .yes ∧ e.qualification check_9698b9dfea35_22.aspect check_9698b9dfea35_22.conduct = .no) :=
  outcomes check_9698b9dfea35_22 e
example : tests check_9698b9dfea35_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十一条（节选）　拟提请常务委员会会议第一次审议的法规案，一般应当在常务委员会会议召开三十日前报送常务委员会办公厅。
义务限定核对·时间地点或场合
-/
def check_f6f074ff7291_21 : Rule :=
  ⟨"拟提请常务委员会会议第一次审议的法规案，一般应当", .occasion, "在常务委员会会议召开三十日前报送常务委员会办公厅"⟩
theorem rule_f6f074ff7291_21 (e : Evidence) :
    (review check_f6f074ff7291_21 e = .matched ↔
      e.scope check_f6f074ff7291_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_f6f074ff7291_21.conduct = .yes ∧ e.qualification check_f6f074ff7291_21.aspect check_f6f074ff7291_21.conduct = .yes) ∧
    (review check_f6f074ff7291_21 e = .wrongQualification ↔
      e.scope check_f6f074ff7291_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_f6f074ff7291_21.conduct = .yes ∧ e.qualification check_f6f074ff7291_21.aspect check_f6f074ff7291_21.conduct = .no) :=
  outcomes check_f6f074ff7291_21 e
example : tests check_f6f074ff7291_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第二十六条（节选）　提请省人民代表大会常务委员会审议的人事任免案，提请机关一般应当在常务委员会会议召开十五日前将人事任免案送至省人民代表大会常务委员会人事任免工作机构。
义务限定核对·时间地点或场合
-/
def check_71f958398023_26 : Rule :=
  ⟨"提请省人民代表大会常务委员会审议的人事任免案，提请机关一般应当", .occasion, "在常务委员会会议召开十五日前将人事任免案送至省人民代表大会常务委员会人事任免工作机构"⟩
theorem rule_71f958398023_26 (e : Evidence) :
    (review check_71f958398023_26 e = .matched ↔
      e.scope check_71f958398023_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_71f958398023_26.conduct = .yes ∧ e.qualification check_71f958398023_26.aspect check_71f958398023_26.conduct = .yes) ∧
    (review check_71f958398023_26 e = .wrongQualification ↔
      e.scope check_71f958398023_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_71f958398023_26.conduct = .yes ∧ e.qualification check_71f958398023_26.aspect check_71f958398023_26.conduct = .no) :=
  outcomes check_71f958398023_26 e
example : tests check_71f958398023_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第三十一条（节选）　代表团或者代表联名提出的议案，一般应当在省人民代表大会主席团决定的会议期间代表提出议案的截止时间之前提出。
义务限定核对·时间地点或场合
-/
def check_718df954bca4_31 : Rule :=
  ⟨"代表团或者代表联名提出的议案，一般应当", .occasion, "在省人民代表大会主席团决定的会议期间代表提出议案的截止时间之前提出"⟩
theorem rule_718df954bca4_31 (e : Evidence) :
    (review check_718df954bca4_31 e = .matched ↔
      e.scope check_718df954bca4_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_718df954bca4_31.conduct = .yes ∧ e.qualification check_718df954bca4_31.aspect check_718df954bca4_31.conduct = .yes) ∧
    (review check_718df954bca4_31 e = .wrongQualification ↔
      e.scope check_718df954bca4_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_718df954bca4_31.conduct = .yes ∧ e.qualification check_718df954bca4_31.aspect check_718df954bca4_31.conduct = .no) :=
  outcomes check_718df954bca4_31 e
example : tests check_718df954bca4_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第五条（节选）　农业机械产品生产者、销售者、维修者应当依法对其生产、销售、维修的农业机械产品质量负责。
义务限定核对·依据或标准
-/
def check_ad99656251ee_5 : Rule :=
  ⟨"农业机械产品生产者、销售者、维修者应当", .basis, "依法对其生产、销售、维修的农业机械产品质量负责"⟩
theorem rule_ad99656251ee_5 (e : Evidence) :
    (review check_ad99656251ee_5 e = .matched ↔
      e.scope check_ad99656251ee_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_ad99656251ee_5.conduct = .yes ∧ e.qualification check_ad99656251ee_5.aspect check_ad99656251ee_5.conduct = .yes) ∧
    (review check_ad99656251ee_5 e = .wrongQualification ↔
      e.scope check_ad99656251ee_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_ad99656251ee_5.conduct = .yes ∧ e.qualification check_ad99656251ee_5.aspect check_ad99656251ee_5.conduct = .no) :=
  outcomes check_ad99656251ee_5 e
example : tests check_ad99656251ee_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第二十条（节选）　确定城市公共汽车客运票价应当依法举行听证。
义务限定核对·依据或标准
-/
def check_6a7ae0dcc4db_20 : Rule :=
  ⟨"确定城市公共汽车客运票价应当", .basis, "依法举行听证"⟩
theorem rule_6a7ae0dcc4db_20 (e : Evidence) :
    (review check_6a7ae0dcc4db_20 e = .matched ↔
      e.scope check_6a7ae0dcc4db_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a7ae0dcc4db_20.conduct = .yes ∧ e.qualification check_6a7ae0dcc4db_20.aspect check_6a7ae0dcc4db_20.conduct = .yes) ∧
    (review check_6a7ae0dcc4db_20 e = .wrongQualification ↔
      e.scope check_6a7ae0dcc4db_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a7ae0dcc4db_20.conduct = .yes ∧ e.qualification check_6a7ae0dcc4db_20.aspect check_6a7ae0dcc4db_20.conduct = .no) :=
  outcomes check_6a7ae0dcc4db_20 e
example : tests check_6a7ae0dcc4db_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第二十一条（节选）　幼儿园应当根据幼儿的年龄特点开展游戏，为幼儿创设游戏条件，提供丰富、适宜、多功能的游戏材料，鼓励和支持幼儿自主选择游戏，保证幼儿有充分的游戏时间和户外活动时间。
义务限定核对·依据或标准
-/
def check_4a2203e96636_21 : Rule :=
  ⟨"幼儿园应当", .basis, "根据幼儿的年龄特点开展游戏，为幼儿创设游戏条件，提供丰富、适宜、多功能的游戏材料，鼓励和支持幼儿自主选择游戏，保证幼儿有充分的游戏时间和户外活动时间"⟩
theorem rule_4a2203e96636_21 (e : Evidence) :
    (review check_4a2203e96636_21 e = .matched ↔
      e.scope check_4a2203e96636_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_4a2203e96636_21.conduct = .yes ∧ e.qualification check_4a2203e96636_21.aspect check_4a2203e96636_21.conduct = .yes) ∧
    (review check_4a2203e96636_21 e = .wrongQualification ↔
      e.scope check_4a2203e96636_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_4a2203e96636_21.conduct = .yes ∧ e.qualification check_4a2203e96636_21.aspect check_4a2203e96636_21.conduct = .no) :=
  outcomes check_4a2203e96636_21 e
example : tests check_4a2203e96636_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三十五条（节选）　信教公民的集体宗教活动一般应当在宗教活动场所内进行。
义务限定核对·时间地点或场合
-/
def check_761811f510b9_35 : Rule :=
  ⟨"信教公民的集体宗教活动一般应当", .occasion, "在宗教活动场所内进行"⟩
theorem rule_761811f510b9_35 (e : Evidence) :
    (review check_761811f510b9_35 e = .matched ↔
      e.scope check_761811f510b9_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_761811f510b9_35.conduct = .yes ∧ e.qualification check_761811f510b9_35.aspect check_761811f510b9_35.conduct = .yes) ∧
    (review check_761811f510b9_35 e = .wrongQualification ↔
      e.scope check_761811f510b9_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_761811f510b9_35.conduct = .yes ∧ e.qualification check_761811f510b9_35.aspect check_761811f510b9_35.conduct = .no) :=
  outcomes check_761811f510b9_35 e
example : tests check_761811f510b9_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第十四条（节选）　土地承包经营权证或者林权证等证书损毁、遗失的，承包方应当及时申请换发或者补发。
义务限定核对·时机与频次
-/
def check_f13257741bc5_14 : Rule :=
  ⟨"土地承包经营权证或者林权证等证书损毁、遗失的，承包方应当", .timing, "及时申请换发或者补发"⟩
theorem rule_f13257741bc5_14 (e : Evidence) :
    (review check_f13257741bc5_14 e = .matched ↔
      e.scope check_f13257741bc5_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_f13257741bc5_14.conduct = .yes ∧ e.qualification check_f13257741bc5_14.aspect check_f13257741bc5_14.conduct = .yes) ∧
    (review check_f13257741bc5_14 e = .wrongQualification ↔
      e.scope check_f13257741bc5_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_f13257741bc5_14.conduct = .yes ∧ e.qualification check_f13257741bc5_14.aspect check_f13257741bc5_14.conduct = .no) :=
  outcomes check_f13257741bc5_14 e
example : tests check_f13257741bc5_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第三十六条（节选）　供电企业和用户应当在供电前根据用户需要和供电企业的供电能力签订供用电合同。
义务限定核对·时间地点或场合
-/
def check_b06286f3bb1d_36 : Rule :=
  ⟨"供电企业和用户应当", .occasion, "在供电前根据用户需要和供电企业的供电能力签订供用电合同"⟩
theorem rule_b06286f3bb1d_36 (e : Evidence) :
    (review check_b06286f3bb1d_36 e = .matched ↔
      e.scope check_b06286f3bb1d_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_b06286f3bb1d_36.conduct = .yes ∧ e.qualification check_b06286f3bb1d_36.aspect check_b06286f3bb1d_36.conduct = .yes) ∧
    (review check_b06286f3bb1d_36 e = .wrongQualification ↔
      e.scope check_b06286f3bb1d_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_b06286f3bb1d_36.conduct = .yes ∧ e.qualification check_b06286f3bb1d_36.aspect check_b06286f3bb1d_36.conduct = .no) :=
  outcomes check_b06286f3bb1d_36 e
example : tests check_b06286f3bb1d_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第二十条（节选）　发包方应当按照竣工结算文件，及时支付竣工结算款。
义务限定核对·依据或标准
-/
def check_49976b2cb930_20 : Rule :=
  ⟨"发包方应当", .basis, "按照竣工结算文件，及时支付竣工结算款"⟩
theorem rule_49976b2cb930_20 (e : Evidence) :
    (review check_49976b2cb930_20 e = .matched ↔
      e.scope check_49976b2cb930_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_49976b2cb930_20.conduct = .yes ∧ e.qualification check_49976b2cb930_20.aspect check_49976b2cb930_20.conduct = .yes) ∧
    (review check_49976b2cb930_20 e = .wrongQualification ↔
      e.scope check_49976b2cb930_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_49976b2cb930_20.conduct = .yes ∧ e.qualification check_49976b2cb930_20.aspect check_49976b2cb930_20.conduct = .no) :=
  outcomes check_49976b2cb930_20 e
example : tests check_49976b2cb930_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十九条（节选）　相关部门以及广播、电视、报刊、网站等媒体应当对社会保障卡居民服务一卡通的政策措施、应用场景和使用方式等进行宣传，引导持卡人和相关单位积极、规范使用社会保障卡，营造良好的用卡环境。
义务限定核对·所涉对象
-/
def check_8762c8b02065_19 : Rule :=
  ⟨"相关部门以及广播、电视、报刊、网站等媒体应当", .target, "对社会保障卡居民服务一卡通的政策措施、应用场景和使用方式等进行宣传，引导持卡人和相关单位积极、规范使用社会保障卡，营造良好的用卡环境"⟩
theorem rule_8762c8b02065_19 (e : Evidence) :
    (review check_8762c8b02065_19 e = .matched ↔
      e.scope check_8762c8b02065_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_8762c8b02065_19.conduct = .yes ∧ e.qualification check_8762c8b02065_19.aspect check_8762c8b02065_19.conduct = .yes) ∧
    (review check_8762c8b02065_19 e = .wrongQualification ↔
      e.scope check_8762c8b02065_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_8762c8b02065_19.conduct = .yes ∧ e.qualification check_8762c8b02065_19.aspect check_8762c8b02065_19.conduct = .no) :=
  outcomes check_8762c8b02065_19 e
example : tests check_8762c8b02065_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第二十八条（节选）　新建建筑物、构筑物应当符合国家和省有关应对气候变化的规定，避免或者减轻热岛效应、狭管效应和光污染。
义务限定核对·依据或标准
-/
def check_5c471251fbd6_28 : Rule :=
  ⟨"新建建筑物、构筑物应当", .basis, "符合国家和省有关应对气候变化的规定，避免或者减轻热岛效应、狭管效应和光污染"⟩
theorem rule_5c471251fbd6_28 (e : Evidence) :
    (review check_5c471251fbd6_28 e = .matched ↔
      e.scope check_5c471251fbd6_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_5c471251fbd6_28.conduct = .yes ∧ e.qualification check_5c471251fbd6_28.aspect check_5c471251fbd6_28.conduct = .yes) ∧
    (review check_5c471251fbd6_28 e = .wrongQualification ↔
      e.scope check_5c471251fbd6_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_5c471251fbd6_28.conduct = .yes ∧ e.qualification check_5c471251fbd6_28.aspect check_5c471251fbd6_28.conduct = .no) :=
  outcomes check_5c471251fbd6_28 e
example : tests check_5c471251fbd6_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第四十条（节选）　皖南古民居、列入红色资源名录的建筑物等的绿色化改造应当符合相关法律、法规规定。
义务限定核对·依据或标准
-/
def check_f0a440e9a47d_40 : Rule :=
  ⟨"皖南古民居、列入红色资源名录的建筑物等的绿色化改造应当", .basis, "符合相关法律、法规规定"⟩
theorem rule_f0a440e9a47d_40 (e : Evidence) :
    (review check_f0a440e9a47d_40 e = .matched ↔
      e.scope check_f0a440e9a47d_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_f0a440e9a47d_40.conduct = .yes ∧ e.qualification check_f0a440e9a47d_40.aspect check_f0a440e9a47d_40.conduct = .yes) ∧
    (review check_f0a440e9a47d_40 e = .wrongQualification ↔
      e.scope check_f0a440e9a47d_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_f0a440e9a47d_40.conduct = .yes ∧ e.qualification check_f0a440e9a47d_40.aspect check_f0a440e9a47d_40.conduct = .no) :=
  outcomes check_f0a440e9a47d_40 e
example : tests check_f0a440e9a47d_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第三条（节选）　街道人大工委应当坚持党的领导，围绕中心、服务大局，依法开展工作。
义务限定核对·原则要求
-/
def check_ec58fb61238f_3 : Rule :=
  ⟨"街道人大工委应当", .principle, "坚持党的领导，围绕中心、服务大局，依法开展工作"⟩
theorem rule_ec58fb61238f_3 (e : Evidence) :
    (review check_ec58fb61238f_3 e = .matched ↔
      e.scope check_ec58fb61238f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_ec58fb61238f_3.conduct = .yes ∧ e.qualification check_ec58fb61238f_3.aspect check_ec58fb61238f_3.conduct = .yes) ∧
    (review check_ec58fb61238f_3 e = .wrongQualification ↔
      e.scope check_ec58fb61238f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_ec58fb61238f_3.conduct = .yes ∧ e.qualification check_ec58fb61238f_3.aspect check_ec58fb61238f_3.conduct = .no) :=
  outcomes check_ec58fb61238f_3 e
example : tests check_ec58fb61238f_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第十二条（节选）　定线旅游客运应当按照班线客运管理，非定线旅游客运按照包车客运管理。
义务限定核对·依据或标准
-/
def check_36842c2a0965_12 : Rule :=
  ⟨"定线旅游客运应当", .basis, "按照班线客运管理，非定线旅游客运按照包车客运管理"⟩
theorem rule_36842c2a0965_12 (e : Evidence) :
    (review check_36842c2a0965_12 e = .matched ↔
      e.scope check_36842c2a0965_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_36842c2a0965_12.conduct = .yes ∧ e.qualification check_36842c2a0965_12.aspect check_36842c2a0965_12.conduct = .yes) ∧
    (review check_36842c2a0965_12 e = .wrongQualification ↔
      e.scope check_36842c2a0965_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_36842c2a0965_12.conduct = .yes ∧ e.qualification check_36842c2a0965_12.aspect check_36842c2a0965_12.conduct = .no) :=
  outcomes check_36842c2a0965_12 e
example : tests check_36842c2a0965_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第四十条（节选）　食品小作坊应当在生产加工场所的显著位置悬挂或者摆放食品小作坊登记证、食品从业人员健康证明和食品安全承诺书，接受社会监督。
义务限定核对·时间地点或场合
-/
def check_fc44524b33ec_40 : Rule :=
  ⟨"食品小作坊应当", .occasion, "在生产加工场所的显著位置悬挂或者摆放食品小作坊登记证、食品从业人员健康证明和食品安全承诺书，接受社会监督"⟩
theorem rule_fc44524b33ec_40 (e : Evidence) :
    (review check_fc44524b33ec_40 e = .matched ↔
      e.scope check_fc44524b33ec_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_fc44524b33ec_40.conduct = .yes ∧ e.qualification check_fc44524b33ec_40.aspect check_fc44524b33ec_40.conduct = .yes) ∧
    (review check_fc44524b33ec_40 e = .wrongQualification ↔
      e.scope check_fc44524b33ec_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_fc44524b33ec_40.conduct = .yes ∧ e.qualification check_fc44524b33ec_40.aspect check_fc44524b33ec_40.conduct = .no) :=
  outcomes check_fc44524b33ec_40 e
example : tests check_fc44524b33ec_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
