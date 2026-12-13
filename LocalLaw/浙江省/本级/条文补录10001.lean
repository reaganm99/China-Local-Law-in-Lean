import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五条（节选）　自贸试验区各片区应当根据国家确定的功能定位，坚持首创性和差别化发展，突出自身特色，加强联动协同，实现优势互补、相互促进。
义务限定核对·依据或标准
-/
def check_908c937e56f6_5 : Rule :=
  ⟨"自贸试验区各片区应当", .basis, "根据国家确定的功能定位，坚持首创性和差别化发展，突出自身特色，加强联动协同，实现优势互补、相互促进"⟩
theorem rule_908c937e56f6_5 (e : Evidence) :
    (review check_908c937e56f6_5 e = .matched ↔
      e.scope check_908c937e56f6_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_908c937e56f6_5.conduct = .yes ∧ e.qualification check_908c937e56f6_5.aspect check_908c937e56f6_5.conduct = .yes) ∧
    (review check_908c937e56f6_5 e = .wrongQualification ↔
      e.scope check_908c937e56f6_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_908c937e56f6_5.conduct = .yes ∧ e.qualification check_908c937e56f6_5.aspect check_908c937e56f6_5.conduct = .no) :=
  outcomes check_908c937e56f6_5 e
example : tests check_908c937e56f6_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第十八条（节选）　区域、行业工会负责人，行业协会负责人，企业工会与工会女职工委员会负责人应当作为职工代表大会代表候选人。
义务限定核对·用途限定
-/
def check_4bce3ffa604a_18 : Rule :=
  ⟨"区域、行业工会负责人，行业协会负责人，企业工会与工会女职工委员会负责人应当", .purpose, "作为职工代表大会代表候选人"⟩
theorem rule_4bce3ffa604a_18 (e : Evidence) :
    (review check_4bce3ffa604a_18 e = .matched ↔
      e.scope check_4bce3ffa604a_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bce3ffa604a_18.conduct = .yes ∧ e.qualification check_4bce3ffa604a_18.aspect check_4bce3ffa604a_18.conduct = .yes) ∧
    (review check_4bce3ffa604a_18 e = .wrongQualification ↔
      e.scope check_4bce3ffa604a_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bce3ffa604a_18.conduct = .yes ∧ e.qualification check_4bce3ffa604a_18.aspect check_4bce3ffa604a_18.conduct = .no) :=
  outcomes check_4bce3ffa604a_18 e
example : tests check_4bce3ffa604a_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第十七条（节选）　各级人民政府及其各部门、企业事业单位、体育社会组织等应当在全民健身月组织开展全民健身宣传和全民健身活动。
义务限定核对·时间地点或场合
-/
def check_b7d210d21da6_17 : Rule :=
  ⟨"各级人民政府及其各部门、企业事业单位、体育社会组织等应当", .occasion, "在全民健身月组织开展全民健身宣传和全民健身活动"⟩
theorem rule_b7d210d21da6_17 (e : Evidence) :
    (review check_b7d210d21da6_17 e = .matched ↔
      e.scope check_b7d210d21da6_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b7d210d21da6_17.conduct = .yes ∧ e.qualification check_b7d210d21da6_17.aspect check_b7d210d21da6_17.conduct = .yes) ∧
    (review check_b7d210d21da6_17 e = .wrongQualification ↔
      e.scope check_b7d210d21da6_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b7d210d21da6_17.conduct = .yes ∧ e.qualification check_b7d210d21da6_17.aspect check_b7d210d21da6_17.conduct = .no) :=
  outcomes check_b7d210d21da6_17 e
example : tests check_b7d210d21da6_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三十五条（节选）　对历史建筑应当根据其历史、科学、艺术价值以及存续年份等不同情况，采取相应措施，实行分类保护。
义务限定核对·依据或标准
-/
def check_40b7dda35bc5_35 : Rule :=
  ⟨"对历史建筑应当", .basis, "根据其历史、科学、艺术价值以及存续年份等不同情况，采取相应措施，实行分类保护"⟩
theorem rule_40b7dda35bc5_35 (e : Evidence) :
    (review check_40b7dda35bc5_35 e = .matched ↔
      e.scope check_40b7dda35bc5_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_40b7dda35bc5_35.conduct = .yes ∧ e.qualification check_40b7dda35bc5_35.aspect check_40b7dda35bc5_35.conduct = .yes) ∧
    (review check_40b7dda35bc5_35 e = .wrongQualification ↔
      e.scope check_40b7dda35bc5_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_40b7dda35bc5_35.conduct = .yes ∧ e.qualification check_40b7dda35bc5_35.aspect check_40b7dda35bc5_35.conduct = .no) :=
  outcomes check_40b7dda35bc5_35 e
example : tests check_40b7dda35bc5_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第四十五条（节选）　受委托代为填写选票或者代为投票的选民，必须按照委托人的意志，填写选票或者投票。
义务限定核对·依据或标准
-/
def check_9ec180083ac7_45 : Rule :=
  ⟨"受委托代为填写选票或者代为投票的选民，必须", .basis, "按照委托人的意志，填写选票或者投票"⟩
theorem rule_9ec180083ac7_45 (e : Evidence) :
    (review check_9ec180083ac7_45 e = .matched ↔
      e.scope check_9ec180083ac7_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_9ec180083ac7_45.conduct = .yes ∧ e.qualification check_9ec180083ac7_45.aspect check_9ec180083ac7_45.conduct = .yes) ∧
    (review check_9ec180083ac7_45 e = .wrongQualification ↔
      e.scope check_9ec180083ac7_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_9ec180083ac7_45.conduct = .yes ∧ e.qualification check_9ec180083ac7_45.aspect check_9ec180083ac7_45.conduct = .no) :=
  outcomes check_9ec180083ac7_45 e
example : tests check_9ec180083ac7_45 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第四十二条（节选）　规划实施情况应当作为衡量各地区、各部门依法履职情况的重要参考。
义务限定核对·用途限定
-/
def check_df5b44209454_42 : Rule :=
  ⟨"规划实施情况应当", .purpose, "作为衡量各地区、各部门依法履职情况的重要参考"⟩
theorem rule_df5b44209454_42 (e : Evidence) :
    (review check_df5b44209454_42 e = .matched ↔
      e.scope check_df5b44209454_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_df5b44209454_42.conduct = .yes ∧ e.qualification check_df5b44209454_42.aspect check_df5b44209454_42.conduct = .yes) ∧
    (review check_df5b44209454_42 e = .wrongQualification ↔
      e.scope check_df5b44209454_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_df5b44209454_42.conduct = .yes ∧ e.qualification check_df5b44209454_42.aspect check_df5b44209454_42.conduct = .no) :=
  outcomes check_df5b44209454_42 e
example : tests check_df5b44209454_42 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第三十四条（节选）　实施房屋征收应当依照国务院房屋征收补偿条例的规定先补偿、后搬迁。
义务限定核对·依据或标准
-/
def check_384a6841e707_34 : Rule :=
  ⟨"实施房屋征收应当", .basis, "依照国务院房屋征收补偿条例的规定先补偿、后搬迁"⟩
theorem rule_384a6841e707_34 (e : Evidence) :
    (review check_384a6841e707_34 e = .matched ↔
      e.scope check_384a6841e707_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_384a6841e707_34.conduct = .yes ∧ e.qualification check_384a6841e707_34.aspect check_384a6841e707_34.conduct = .yes) ∧
    (review check_384a6841e707_34 e = .wrongQualification ↔
      e.scope check_384a6841e707_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_384a6841e707_34.conduct = .yes ∧ e.qualification check_384a6841e707_34.aspect check_384a6841e707_34.conduct = .no) :=
  outcomes check_384a6841e707_34 e
example : tests check_384a6841e707_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第三十八条（节选）　本条例第十四条、第三十一条和第三十三条规定的公告应当在房屋征收范围内的住宅小区主要出入口、公告栏等醒目位置张贴，通过政府门户网站、报纸等媒体发布。
义务限定核对·时间地点或场合
-/
def check_384a6841e707_38 : Rule :=
  ⟨"本条例第十四条、第三十一条和第三十三条规定的公告应当", .occasion, "在房屋征收范围内的住宅小区主要出入口、公告栏等醒目位置张贴，通过政府门户网站、报纸等媒体发布"⟩
theorem rule_384a6841e707_38 (e : Evidence) :
    (review check_384a6841e707_38 e = .matched ↔
      e.scope check_384a6841e707_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_384a6841e707_38.conduct = .yes ∧ e.qualification check_384a6841e707_38.aspect check_384a6841e707_38.conduct = .yes) ∧
    (review check_384a6841e707_38 e = .wrongQualification ↔
      e.scope check_384a6841e707_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_384a6841e707_38.conduct = .yes ∧ e.qualification check_384a6841e707_38.aspect check_384a6841e707_38.conduct = .no) :=
  outcomes check_384a6841e707_38 e
example : tests check_384a6841e707_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第四十七条（节选）　公交车、公路营运载客汽车应当按照指定的线路、地点行驶或者停靠。
义务限定核对·依据或标准
-/
def check_8466f6c8c5a3_47 : Rule :=
  ⟨"公交车、公路营运载客汽车应当", .basis, "按照指定的线路、地点行驶或者停靠"⟩
theorem rule_8466f6c8c5a3_47 (e : Evidence) :
    (review check_8466f6c8c5a3_47 e = .matched ↔
      e.scope check_8466f6c8c5a3_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_8466f6c8c5a3_47.conduct = .yes ∧ e.qualification check_8466f6c8c5a3_47.aspect check_8466f6c8c5a3_47.conduct = .yes) ∧
    (review check_8466f6c8c5a3_47 e = .wrongQualification ↔
      e.scope check_8466f6c8c5a3_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_8466f6c8c5a3_47.conduct = .yes ∧ e.qualification check_8466f6c8c5a3_47.aspect check_8466f6c8c5a3_47.conduct = .no) :=
  outcomes check_8466f6c8c5a3_47 e
example : tests check_8466f6c8c5a3_47 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第三十八条（节选）　审计结果及其整改情况应当作为考核、任免、奖惩领导干部和制定政策、完善制度、行政决策、预算编制、绩效管理、监督检查等的重要参考。
义务限定核对·用途限定
-/
def check_0c47ceb99515_38 : Rule :=
  ⟨"审计结果及其整改情况应当", .purpose, "作为考核、任免、奖惩领导干部和制定政策、完善制度、行政决策、预算编制、绩效管理、监督检查等的重要参考"⟩
theorem rule_0c47ceb99515_38 (e : Evidence) :
    (review check_0c47ceb99515_38 e = .matched ↔
      e.scope check_0c47ceb99515_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c47ceb99515_38.conduct = .yes ∧ e.qualification check_0c47ceb99515_38.aspect check_0c47ceb99515_38.conduct = .yes) ∧
    (review check_0c47ceb99515_38 e = .wrongQualification ↔
      e.scope check_0c47ceb99515_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c47ceb99515_38.conduct = .yes ∧ e.qualification check_0c47ceb99515_38.aspect check_0c47ceb99515_38.conduct = .no) :=
  outcomes check_0c47ceb99515_38 e
example : tests check_0c47ceb99515_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第三条（节选）　就业是最基本的民生，促进就业工作应当坚持中国共产党的领导。
义务限定核对·原则要求
-/
def check_14fe127ce9b8_3 : Rule :=
  ⟨"就业是最基本的民生，促进就业工作应当", .principle, "坚持中国共产党的领导"⟩
theorem rule_14fe127ce9b8_3 (e : Evidence) :
    (review check_14fe127ce9b8_3 e = .matched ↔
      e.scope check_14fe127ce9b8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_14fe127ce9b8_3.conduct = .yes ∧ e.qualification check_14fe127ce9b8_3.aspect check_14fe127ce9b8_3.conduct = .yes) ∧
    (review check_14fe127ce9b8_3 e = .wrongQualification ↔
      e.scope check_14fe127ce9b8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_14fe127ce9b8_3.conduct = .yes ∧ e.qualification check_14fe127ce9b8_3.aspect check_14fe127ce9b8_3.conduct = .no) :=
  outcomes check_14fe127ce9b8_3 e
example : tests check_14fe127ce9b8_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第九条（节选）　技术经纪人在经纪活动中应当将订约机会和交易情况如实、及时地提供给当事人各方，真实反映当事人各方的履约能力、知识产权情况，按照约定为当事人保守商业秘密，协调技术合同的全面履行。
义务限定核对·处置对象
-/
def check_ab5d506e1e08_9 : Rule :=
  ⟨"技术经纪人在经纪活动中应当", .subjectMatter, "将订约机会和交易情况如实、及时地提供给当事人各方，真实反映当事人各方的履约能力、知识产权情况，按照约定为当事人保守商业秘密，协调技术合同的全面履行"⟩
theorem rule_ab5d506e1e08_9 (e : Evidence) :
    (review check_ab5d506e1e08_9 e = .matched ↔
      e.scope check_ab5d506e1e08_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_ab5d506e1e08_9.conduct = .yes ∧ e.qualification check_ab5d506e1e08_9.aspect check_ab5d506e1e08_9.conduct = .yes) ∧
    (review check_ab5d506e1e08_9 e = .wrongQualification ↔
      e.scope check_ab5d506e1e08_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_ab5d506e1e08_9.conduct = .yes ∧ e.qualification check_ab5d506e1e08_9.aspect check_ab5d506e1e08_9.conduct = .no) :=
  outcomes check_ab5d506e1e08_9 e
example : tests check_ab5d506e1e08_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第八条（节选）　审批机关在审批前应当根据不同情况和有关规定要求，采取征询、论证或者听证等方式充分听取利害关系人的意见。
义务限定核对·依据或标准
-/
def check_bfbeabfd8dc9_8 : Rule :=
  ⟨"审批机关在审批前应当", .basis, "根据不同情况和有关规定要求，采取征询、论证或者听证等方式充分听取利害关系人的意见"⟩
theorem rule_bfbeabfd8dc9_8 (e : Evidence) :
    (review check_bfbeabfd8dc9_8 e = .matched ↔
      e.scope check_bfbeabfd8dc9_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_bfbeabfd8dc9_8.conduct = .yes ∧ e.qualification check_bfbeabfd8dc9_8.aspect check_bfbeabfd8dc9_8.conduct = .yes) ∧
    (review check_bfbeabfd8dc9_8 e = .wrongQualification ↔
      e.scope check_bfbeabfd8dc9_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_bfbeabfd8dc9_8.conduct = .yes ∧ e.qualification check_bfbeabfd8dc9_8.aspect check_bfbeabfd8dc9_8.conduct = .no) :=
  outcomes check_bfbeabfd8dc9_8 e
example : tests check_bfbeabfd8dc9_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第十五条（节选）　集体所有的山林应当坚持统分结合的双层经营体制，稳定林业承包生产责任制，引导林农实行多种形式的联合采伐、联合造林和实行股份合作制经营。
义务限定核对·原则要求
-/
def check_1c112990b7c6_15 : Rule :=
  ⟨"集体所有的山林应当", .principle, "坚持统分结合的双层经营体制，稳定林业承包生产责任制，引导林农实行多种形式的联合采伐、联合造林和实行股份合作制经营"⟩
theorem rule_1c112990b7c6_15 (e : Evidence) :
    (review check_1c112990b7c6_15 e = .matched ↔
      e.scope check_1c112990b7c6_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_1c112990b7c6_15.conduct = .yes ∧ e.qualification check_1c112990b7c6_15.aspect check_1c112990b7c6_15.conduct = .yes) ∧
    (review check_1c112990b7c6_15 e = .wrongQualification ↔
      e.scope check_1c112990b7c6_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_1c112990b7c6_15.conduct = .yes ∧ e.qualification check_1c112990b7c6_15.aspect check_1c112990b7c6_15.conduct = .no) :=
  outcomes check_1c112990b7c6_15 e
example : tests check_1c112990b7c6_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第七条（节选）　县级以上河湖长应当按照流域统一管理和区域分级管理相结合的管理体制，组织水行政主管部门和其他河湖长制联席会议成员单位制定责任河湖保护治理方案，明确任务清单和责任清单，推动建立区域间、部门间协调联动机制，协调和督促解决河湖保护治理重大问题。
义务限定核对·依据或标准
-/
def check_f25a06d57161_7 : Rule :=
  ⟨"县级以上河湖长应当", .basis, "按照流域统一管理和区域分级管理相结合的管理体制，组织水行政主管部门和其他河湖长制联席会议成员单位制定责任河湖保护治理方案，明确任务清单和责任清单，推动建立区域间、部门间协调联动机制，协调和督促解决河湖保护治理重大问题"⟩
theorem rule_f25a06d57161_7 (e : Evidence) :
    (review check_f25a06d57161_7 e = .matched ↔
      e.scope check_f25a06d57161_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_f25a06d57161_7.conduct = .yes ∧ e.qualification check_f25a06d57161_7.aspect check_f25a06d57161_7.conduct = .yes) ∧
    (review check_f25a06d57161_7 e = .wrongQualification ↔
      e.scope check_f25a06d57161_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_f25a06d57161_7.conduct = .yes ∧ e.qualification check_f25a06d57161_7.aspect check_f25a06d57161_7.conduct = .no) :=
  outcomes check_f25a06d57161_7 e
example : tests check_f25a06d57161_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第二十八条（节选）　航道通航条件影响评价应当遵守国家有关技术规范。
义务限定核对·依据或标准
-/
def check_ca370df2a79b_28 : Rule :=
  ⟨"航道通航条件影响评价应当", .basis, "遵守国家有关技术规范"⟩
theorem rule_ca370df2a79b_28 (e : Evidence) :
    (review check_ca370df2a79b_28 e = .matched ↔
      e.scope check_ca370df2a79b_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca370df2a79b_28.conduct = .yes ∧ e.qualification check_ca370df2a79b_28.aspect check_ca370df2a79b_28.conduct = .yes) ∧
    (review check_ca370df2a79b_28 e = .wrongQualification ↔
      e.scope check_ca370df2a79b_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca370df2a79b_28.conduct = .yes ∧ e.qualification check_ca370df2a79b_28.aspect check_ca370df2a79b_28.conduct = .no) :=
  outcomes check_ca370df2a79b_28 e
example : tests check_ca370df2a79b_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第三十七条（节选）　风景名胜区内的历史文化街区、历史建筑、传统民居应当依法严格保护，保持传统格局、历史风貌、空间尺度以及与其相互依存的自然景观和环境。
义务限定核对·依据或标准
-/
def check_5e3d94522811_37 : Rule :=
  ⟨"风景名胜区内的历史文化街区、历史建筑、传统民居应当", .basis, "依法严格保护，保持传统格局、历史风貌、空间尺度以及与其相互依存的自然景观和环境"⟩
theorem rule_5e3d94522811_37 (e : Evidence) :
    (review check_5e3d94522811_37 e = .matched ↔
      e.scope check_5e3d94522811_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_5e3d94522811_37.conduct = .yes ∧ e.qualification check_5e3d94522811_37.aspect check_5e3d94522811_37.conduct = .yes) ∧
    (review check_5e3d94522811_37 e = .wrongQualification ↔
      e.scope check_5e3d94522811_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_5e3d94522811_37.conduct = .yes ∧ e.qualification check_5e3d94522811_37.aspect check_5e3d94522811_37.conduct = .no) :=
  outcomes check_5e3d94522811_37 e
example : tests check_5e3d94522811_37 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第三十条（节选）　备用饮用水水源应当根据实际情况，按照饮用水水源保护区的有关规定划定保护范围并实施管理。
义务限定核对·依据或标准
-/
def check_438db5583ffe_30 : Rule :=
  ⟨"备用饮用水水源应当", .basis, "根据实际情况，按照饮用水水源保护区的有关规定划定保护范围并实施管理"⟩
theorem rule_438db5583ffe_30 (e : Evidence) :
    (review check_438db5583ffe_30 e = .matched ↔
      e.scope check_438db5583ffe_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_438db5583ffe_30.conduct = .yes ∧ e.qualification check_438db5583ffe_30.aspect check_438db5583ffe_30.conduct = .yes) ∧
    (review check_438db5583ffe_30 e = .wrongQualification ↔
      e.scope check_438db5583ffe_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_438db5583ffe_30.conduct = .yes ∧ e.qualification check_438db5583ffe_30.aspect check_438db5583ffe_30.conduct = .no) :=
  outcomes check_438db5583ffe_30 e
example : tests check_438db5583ffe_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
