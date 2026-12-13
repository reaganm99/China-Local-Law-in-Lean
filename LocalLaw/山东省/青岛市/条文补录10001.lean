import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第十五条（节选）　经贸、科技等部门及其他有关行业管理部门,应当根据国家、省、市产业政策,对个体工商户和私营企业在投资方向、产品结构、科技信息等方面提供指导、咨询和服务。
义务限定核对·依据或标准
-/
def check_f5bed2c6b44f_15 : Rule :=
  ⟨"经贸、科技等部门及其他有关行业管理部门,应当", .basis, "根据国家、省、市产业政策,对个体工商户和私营企业在投资方向、产品结构、科技信息等方面提供指导、咨询和服务"⟩
theorem rule_f5bed2c6b44f_15 (e : Evidence) :
    (review check_f5bed2c6b44f_15 e = .matched ↔
      e.scope check_f5bed2c6b44f_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_f5bed2c6b44f_15.conduct = .yes ∧ e.qualification check_f5bed2c6b44f_15.aspect check_f5bed2c6b44f_15.conduct = .yes) ∧
    (review check_f5bed2c6b44f_15 e = .wrongQualification ↔
      e.scope check_f5bed2c6b44f_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_f5bed2c6b44f_15.conduct = .yes ∧ e.qualification check_f5bed2c6b44f_15.aspect check_f5bed2c6b44f_15.conduct = .no) :=
  outcomes check_f5bed2c6b44f_15 e
example : tests check_f5bed2c6b44f_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第八条（节选）　城市规划区范围外的公办小学应当按照服务半径规划设置，服务半径原则上不超过二公里。
义务限定核对·依据或标准
-/
def check_ac34d7313b31_8 : Rule :=
  ⟨"城市规划区范围外的公办小学应当", .basis, "按照服务半径规划设置，服务半径原则上不超过二公里"⟩
theorem rule_ac34d7313b31_8 (e : Evidence) :
    (review check_ac34d7313b31_8 e = .matched ↔
      e.scope check_ac34d7313b31_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_ac34d7313b31_8.conduct = .yes ∧ e.qualification check_ac34d7313b31_8.aspect check_ac34d7313b31_8.conduct = .yes) ∧
    (review check_ac34d7313b31_8 e = .wrongQualification ↔
      e.scope check_ac34d7313b31_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_ac34d7313b31_8.conduct = .yes ∧ e.qualification check_ac34d7313b31_8.aspect check_ac34d7313b31_8.conduct = .no) :=
  outcomes check_ac34d7313b31_8 e
example : tests check_ac34d7313b31_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第三十六条（节选）　行政执法检查应当依法依规进行。
义务限定核对·依据或标准
-/
def check_b9ee649dd88f_36 : Rule :=
  ⟨"行政执法检查应当", .basis, "依法依规进行"⟩
theorem rule_b9ee649dd88f_36 (e : Evidence) :
    (review check_b9ee649dd88f_36 e = .matched ↔
      e.scope check_b9ee649dd88f_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_b9ee649dd88f_36.conduct = .yes ∧ e.qualification check_b9ee649dd88f_36.aspect check_b9ee649dd88f_36.conduct = .yes) ∧
    (review check_b9ee649dd88f_36 e = .wrongQualification ↔
      e.scope check_b9ee649dd88f_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_b9ee649dd88f_36.conduct = .yes ∧ e.qualification check_b9ee649dd88f_36.aspect check_b9ee649dd88f_36.conduct = .no) :=
  outcomes check_b9ee649dd88f_36 e
example : tests check_b9ee649dd88f_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第十九条（节选）　被征收人选择房屋补偿所需的房屋数量超出征收公告载明的补偿房源数量的，补充用于房屋补偿的房源应当在房屋征收范围内进行公告。
义务限定核对·时间地点或场合
-/
def check_a5073362bb07_19 : Rule :=
  ⟨"被征收人选择房屋补偿所需的房屋数量超出征收公告载明的补偿房源数量的，补充用于房屋补偿的房源应当", .occasion, "在房屋征收范围内进行公告"⟩
theorem rule_a5073362bb07_19 (e : Evidence) :
    (review check_a5073362bb07_19 e = .matched ↔
      e.scope check_a5073362bb07_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_a5073362bb07_19.conduct = .yes ∧ e.qualification check_a5073362bb07_19.aspect check_a5073362bb07_19.conduct = .yes) ∧
    (review check_a5073362bb07_19 e = .wrongQualification ↔
      e.scope check_a5073362bb07_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_a5073362bb07_19.conduct = .yes ∧ e.qualification check_a5073362bb07_19.aspect check_a5073362bb07_19.conduct = .no) :=
  outcomes check_a5073362bb07_19 e
example : tests check_a5073362bb07_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第十六条（节选）　城市公共供水设施建设工程验收合格后,应当由供水企业统一管理。
义务限定核对·实施方
-/
def check_4b925ffb6665_16 : Rule :=
  ⟨"城市公共供水设施建设工程验收合格后,应当", .executor, "由供水企业统一管理"⟩
theorem rule_4b925ffb6665_16 (e : Evidence) :
    (review check_4b925ffb6665_16 e = .matched ↔
      e.scope check_4b925ffb6665_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_4b925ffb6665_16.conduct = .yes ∧ e.qualification check_4b925ffb6665_16.aspect check_4b925ffb6665_16.conduct = .yes) ∧
    (review check_4b925ffb6665_16 e = .wrongQualification ↔
      e.scope check_4b925ffb6665_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_4b925ffb6665_16.conduct = .yes ∧ e.qualification check_4b925ffb6665_16.aspect check_4b925ffb6665_16.conduct = .no) :=
  outcomes check_4b925ffb6665_16 e
example : tests check_4b925ffb6665_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第三十条（节选）　停止供水时间超过十八小时的,应当采取临时供水措施,保障居民基本生活用水。
义务限定核对·行为方式
-/
def check_4b925ffb6665_30 : Rule :=
  ⟨"停止供水时间超过十八小时的,应当", .means, "采取临时供水措施,保障居民基本生活用水"⟩
theorem rule_4b925ffb6665_30 (e : Evidence) :
    (review check_4b925ffb6665_30 e = .matched ↔
      e.scope check_4b925ffb6665_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_4b925ffb6665_30.conduct = .yes ∧ e.qualification check_4b925ffb6665_30.aspect check_4b925ffb6665_30.conduct = .yes) ∧
    (review check_4b925ffb6665_30 e = .wrongQualification ↔
      e.scope check_4b925ffb6665_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_4b925ffb6665_30.conduct = .yes ∧ e.qualification check_4b925ffb6665_30.aspect check_4b925ffb6665_30.conduct = .no) :=
  outcomes check_4b925ffb6665_30 e
example : tests check_4b925ffb6665_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第三十条（节选）　城市规划区内的山体应当向公众开放，与临近的城市开放空间保持通透，规划建设绿色通廊。
义务限定核对·接收方
-/
def check_f8e0212388ad_30 : Rule :=
  ⟨"城市规划区内的山体应当", .recipient, "向公众开放，与临近的城市开放空间保持通透，规划建设绿色通廊"⟩
theorem rule_f8e0212388ad_30 (e : Evidence) :
    (review check_f8e0212388ad_30 e = .matched ↔
      e.scope check_f8e0212388ad_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_f8e0212388ad_30.conduct = .yes ∧ e.qualification check_f8e0212388ad_30.aspect check_f8e0212388ad_30.conduct = .yes) ∧
    (review check_f8e0212388ad_30 e = .wrongQualification ↔
      e.scope check_f8e0212388ad_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_f8e0212388ad_30.conduct = .yes ∧ e.qualification check_f8e0212388ad_30.aspect check_f8e0212388ad_30.conduct = .no) :=
  outcomes check_f8e0212388ad_30 e
example : tests check_f8e0212388ad_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第五条（节选）　生产烟草制品,应当依法申领烟草专卖生产企业许可证。
义务限定核对·依据或标准
-/
def check_0c68bfe09d54_5 : Rule :=
  ⟨"生产烟草制品,应当", .basis, "依法申领烟草专卖生产企业许可证"⟩
theorem rule_0c68bfe09d54_5 (e : Evidence) :
    (review check_0c68bfe09d54_5 e = .matched ↔
      e.scope check_0c68bfe09d54_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c68bfe09d54_5.conduct = .yes ∧ e.qualification check_0c68bfe09d54_5.aspect check_0c68bfe09d54_5.conduct = .yes) ∧
    (review check_0c68bfe09d54_5 e = .wrongQualification ↔
      e.scope check_0c68bfe09d54_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c68bfe09d54_5.conduct = .yes ∧ e.qualification check_0c68bfe09d54_5.aspect check_0c68bfe09d54_5.conduct = .no) :=
  outcomes check_0c68bfe09d54_5 e
example : tests check_0c68bfe09d54_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第八条（节选）　取得烟草专卖零售许可证的单位和个人,应当按照规定的经营范围在核定地点亮证从事烟草制品的零售业务。
义务限定核对·依据或标准
-/
def check_0c68bfe09d54_8 : Rule :=
  ⟨"取得烟草专卖零售许可证的单位和个人,应当", .basis, "按照规定的经营范围在核定地点亮证从事烟草制品的零售业务"⟩
theorem rule_0c68bfe09d54_8 (e : Evidence) :
    (review check_0c68bfe09d54_8 e = .matched ↔
      e.scope check_0c68bfe09d54_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c68bfe09d54_8.conduct = .yes ∧ e.qualification check_0c68bfe09d54_8.aspect check_0c68bfe09d54_8.conduct = .yes) ∧
    (review check_0c68bfe09d54_8 e = .wrongQualification ↔
      e.scope check_0c68bfe09d54_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c68bfe09d54_8.conduct = .yes ∧ e.qualification check_0c68bfe09d54_8.aspect check_0c68bfe09d54_8.conduct = .no) :=
  outcomes check_0c68bfe09d54_8 e
example : tests check_0c68bfe09d54_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第二十六条（节选）　经济责任审计结果应当作为考核、任免、奖惩该主要负责人的重要依据。
义务限定核对·用途限定
-/
def check_f4da8b1917eb_26 : Rule :=
  ⟨"经济责任审计结果应当", .purpose, "作为考核、任免、奖惩该主要负责人的重要依据"⟩
theorem rule_f4da8b1917eb_26 (e : Evidence) :
    (review check_f4da8b1917eb_26 e = .matched ↔
      e.scope check_f4da8b1917eb_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_f4da8b1917eb_26.conduct = .yes ∧ e.qualification check_f4da8b1917eb_26.aspect check_f4da8b1917eb_26.conduct = .yes) ∧
    (review check_f4da8b1917eb_26 e = .wrongQualification ↔
      e.scope check_f4da8b1917eb_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_f4da8b1917eb_26.conduct = .yes ∧ e.qualification check_f4da8b1917eb_26.aspect check_f4da8b1917eb_26.conduct = .no) :=
  outcomes check_f4da8b1917eb_26 e
example : tests check_f4da8b1917eb_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第三条（节选）　教育督导应当依法、科学开展，遵循教育规律，坚持实事求是、客观公正，坚持对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重，监督与指导并重。
义务限定核对·依据或标准
-/
def check_b1ab4f580d0f_3 : Rule :=
  ⟨"教育督导应当", .basis, "依法、科学开展，遵循教育规律，坚持实事求是、客观公正，坚持对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重，监督与指导并重"⟩
theorem rule_b1ab4f580d0f_3 (e : Evidence) :
    (review check_b1ab4f580d0f_3 e = .matched ↔
      e.scope check_b1ab4f580d0f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1ab4f580d0f_3.conduct = .yes ∧ e.qualification check_b1ab4f580d0f_3.aspect check_b1ab4f580d0f_3.conduct = .yes) ∧
    (review check_b1ab4f580d0f_3 e = .wrongQualification ↔
      e.scope check_b1ab4f580d0f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1ab4f580d0f_3.conduct = .yes ∧ e.qualification check_b1ab4f580d0f_3.aspect check_b1ab4f580d0f_3.conduct = .no) :=
  outcomes check_b1ab4f580d0f_3 e
example : tests check_b1ab4f580d0f_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第十三条（节选）　旅行社、导游、领队应当向旅游者告知和解释旅游文明行为规范，引导旅游者健康、文明旅游。
义务限定核对·接收方
-/
def check_4d9f38e8a458_13 : Rule :=
  ⟨"旅行社、导游、领队应当", .recipient, "向旅游者告知和解释旅游文明行为规范，引导旅游者健康、文明旅游"⟩
theorem rule_4d9f38e8a458_13 (e : Evidence) :
    (review check_4d9f38e8a458_13 e = .matched ↔
      e.scope check_4d9f38e8a458_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_4d9f38e8a458_13.conduct = .yes ∧ e.qualification check_4d9f38e8a458_13.aspect check_4d9f38e8a458_13.conduct = .yes) ∧
    (review check_4d9f38e8a458_13 e = .wrongQualification ↔
      e.scope check_4d9f38e8a458_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_4d9f38e8a458_13.conduct = .yes ∧ e.qualification check_4d9f38e8a458_13.aspect check_4d9f38e8a458_13.conduct = .no) :=
  outcomes check_4d9f38e8a458_13 e
example : tests check_4d9f38e8a458_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
