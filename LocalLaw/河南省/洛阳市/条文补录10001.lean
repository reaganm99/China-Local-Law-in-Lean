import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第十条（节选）　业主委员会、物业管理委员会或者业主大会筹备组、业主委员会换届选举工作组应当在业主大会选举、表决前核实业主身份。
义务限定核对·时间地点或场合
-/
def check_f5f9713e0230_10 : Rule :=
  ⟨"业主委员会、物业管理委员会或者业主大会筹备组、业主委员会换届选举工作组应当", .occasion, "在业主大会选举、表决前核实业主身份"⟩
theorem rule_f5f9713e0230_10 (e : Evidence) :
    (review check_f5f9713e0230_10 e = .matched ↔
      e.scope check_f5f9713e0230_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_f5f9713e0230_10.conduct = .yes ∧ e.qualification check_f5f9713e0230_10.aspect check_f5f9713e0230_10.conduct = .yes) ∧
    (review check_f5f9713e0230_10 e = .wrongQualification ↔
      e.scope check_f5f9713e0230_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_f5f9713e0230_10.conduct = .yes ∧ e.qualification check_f5f9713e0230_10.aspect check_f5f9713e0230_10.conduct = .no) :=
  outcomes check_f5f9713e0230_10 e
example : tests check_f5f9713e0230_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第七条（节选）　关林保护范围和建设控制地带应当依法划定、公布，设置保护标志和界桩，并与世界文化遗产保护要求相衔接。
义务限定核对·依据或标准
-/
def check_d1fe0527a545_7 : Rule :=
  ⟨"关林保护范围和建设控制地带应当", .basis, "依法划定、公布，设置保护标志和界桩，并与世界文化遗产保护要求相衔接"⟩
theorem rule_d1fe0527a545_7 (e : Evidence) :
    (review check_d1fe0527a545_7 e = .matched ↔
      e.scope check_d1fe0527a545_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_d1fe0527a545_7.conduct = .yes ∧ e.qualification check_d1fe0527a545_7.aspect check_d1fe0527a545_7.conduct = .yes) ∧
    (review check_d1fe0527a545_7 e = .wrongQualification ↔
      e.scope check_d1fe0527a545_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_d1fe0527a545_7.conduct = .yes ∧ e.qualification check_d1fe0527a545_7.aspect check_d1fe0527a545_7.conduct = .no) :=
  outcomes check_d1fe0527a545_7 e
example : tests check_d1fe0527a545_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第三十一条（节选）　任何单位和个人，都应当按照市容环境卫生行政主管部门规定的时间、地点、方式倾倒垃圾。
义务限定核对·依据或标准
-/
def check_093afb1bf54f_31 : Rule :=
  ⟨"任何单位和个人，都应当", .basis, "按照市容环境卫生行政主管部门规定的时间、地点、方式倾倒垃圾"⟩
theorem rule_093afb1bf54f_31 (e : Evidence) :
    (review check_093afb1bf54f_31 e = .matched ↔
      e.scope check_093afb1bf54f_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_093afb1bf54f_31.conduct = .yes ∧ e.qualification check_093afb1bf54f_31.aspect check_093afb1bf54f_31.conduct = .yes) ∧
    (review check_093afb1bf54f_31 e = .wrongQualification ↔
      e.scope check_093afb1bf54f_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_093afb1bf54f_31.conduct = .yes ∧ e.qualification check_093afb1bf54f_31.aspect check_093afb1bf54f_31.conduct = .no) :=
  outcomes check_093afb1bf54f_31 e
example : tests check_093afb1bf54f_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第十六条（节选）　城市河渠建设治理应当坚持以人为本的理念，合理布设生态绿化、人文景观、休闲步道、文体娱乐等设施，保护生态功能和河渠历史风貌，维持河渠的自然形态，美化城市河渠环境。
义务限定核对·原则要求
-/
def check_cb13cb02385b_16 : Rule :=
  ⟨"城市河渠建设治理应当", .principle, "坚持以人为本的理念，合理布设生态绿化、人文景观、休闲步道、文体娱乐等设施，保护生态功能和河渠历史风貌，维持河渠的自然形态，美化城市河渠环境"⟩
theorem rule_cb13cb02385b_16 (e : Evidence) :
    (review check_cb13cb02385b_16 e = .matched ↔
      e.scope check_cb13cb02385b_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_cb13cb02385b_16.conduct = .yes ∧ e.qualification check_cb13cb02385b_16.aspect check_cb13cb02385b_16.conduct = .yes) ∧
    (review check_cb13cb02385b_16 e = .wrongQualification ↔
      e.scope check_cb13cb02385b_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_cb13cb02385b_16.conduct = .yes ∧ e.qualification check_cb13cb02385b_16.aspect check_cb13cb02385b_16.conduct = .no) :=
  outcomes check_cb13cb02385b_16 e
example : tests check_cb13cb02385b_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第十条（节选）　在城市绿线范围内，不符合规划要求的建筑物或者构筑物以及其他设施应当依法限期迁出。
义务限定核对·依据或标准
-/
def check_5c446d6390f4_10 : Rule :=
  ⟨"在城市绿线范围内，不符合规划要求的建筑物或者构筑物以及其他设施应当", .basis, "依法限期迁出"⟩
theorem rule_5c446d6390f4_10 (e : Evidence) :
    (review check_5c446d6390f4_10 e = .matched ↔
      e.scope check_5c446d6390f4_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_5c446d6390f4_10.conduct = .yes ∧ e.qualification check_5c446d6390f4_10.aspect check_5c446d6390f4_10.conduct = .yes) ∧
    (review check_5c446d6390f4_10 e = .wrongQualification ↔
      e.scope check_5c446d6390f4_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_5c446d6390f4_10.conduct = .yes ∧ e.qualification check_5c446d6390f4_10.aspect check_5c446d6390f4_10.conduct = .no) :=
  outcomes check_5c446d6390f4_10 e
example : tests check_5c446d6390f4_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第十三条（节选）　制作出版物、影视节目和音像制品等需要在汉魏故城进行拍摄活动的，拍摄方或者制作方应当依法履行报批手续，制订文物保护预案，落实保护措施，并接受汉魏故城保护管理机构的监督。
义务限定核对·依据或标准
-/
def check_2788ff0531ad_13 : Rule :=
  ⟨"制作出版物、影视节目和音像制品等需要在汉魏故城进行拍摄活动的，拍摄方或者制作方应当", .basis, "依法履行报批手续，制订文物保护预案，落实保护措施，并接受汉魏故城保护管理机构的监督"⟩
theorem rule_2788ff0531ad_13 (e : Evidence) :
    (review check_2788ff0531ad_13 e = .matched ↔
      e.scope check_2788ff0531ad_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_2788ff0531ad_13.conduct = .yes ∧ e.qualification check_2788ff0531ad_13.aspect check_2788ff0531ad_13.conduct = .yes) ∧
    (review check_2788ff0531ad_13 e = .wrongQualification ↔
      e.scope check_2788ff0531ad_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_2788ff0531ad_13.conduct = .yes ∧ e.qualification check_2788ff0531ad_13.aspect check_2788ff0531ad_13.conduct = .no) :=
  outcomes check_2788ff0531ad_13 e
example : tests check_2788ff0531ad_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第四条（节选）　环境保护教育应当坚持统一规划、分级管理、单位组织、全民参加，经常教育与集中教育相结合、普及教育与重点教育相结合、理论教育与实践教育相结合的原则。
义务限定核对·原则要求
-/
def check_bc61a6a7e48a_4 : Rule :=
  ⟨"环境保护教育应当", .principle, "坚持统一规划、分级管理、单位组织、全民参加，经常教育与集中教育相结合、普及教育与重点教育相结合、理论教育与实践教育相结合的原则"⟩
theorem rule_bc61a6a7e48a_4 (e : Evidence) :
    (review check_bc61a6a7e48a_4 e = .matched ↔
      e.scope check_bc61a6a7e48a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc61a6a7e48a_4.conduct = .yes ∧ e.qualification check_bc61a6a7e48a_4.aspect check_bc61a6a7e48a_4.conduct = .yes) ∧
    (review check_bc61a6a7e48a_4 e = .wrongQualification ↔
      e.scope check_bc61a6a7e48a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc61a6a7e48a_4.conduct = .yes ∧ e.qualification check_bc61a6a7e48a_4.aspect check_bc61a6a7e48a_4.conduct = .no) :=
  outcomes check_bc61a6a7e48a_4 e
example : tests check_bc61a6a7e48a_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第十六条（节选）　利用隋唐洛阳城遗址拍摄电影、电视等影像资料以及举办大型活动，拍摄方或者举办方应当依法履行报批手续，制订文物保护预案，落实保护措施，并接受市文物行政部门的监督。
义务限定核对·依据或标准
-/
def check_8c0e0afa0314_16 : Rule :=
  ⟨"利用隋唐洛阳城遗址拍摄电影、电视等影像资料以及举办大型活动，拍摄方或者举办方应当", .basis, "依法履行报批手续，制订文物保护预案，落实保护措施，并接受市文物行政部门的监督"⟩
theorem rule_8c0e0afa0314_16 (e : Evidence) :
    (review check_8c0e0afa0314_16 e = .matched ↔
      e.scope check_8c0e0afa0314_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c0e0afa0314_16.conduct = .yes ∧ e.qualification check_8c0e0afa0314_16.aspect check_8c0e0afa0314_16.conduct = .yes) ∧
    (review check_8c0e0afa0314_16 e = .wrongQualification ↔
      e.scope check_8c0e0afa0314_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c0e0afa0314_16.conduct = .yes ∧ e.qualification check_8c0e0afa0314_16.aspect check_8c0e0afa0314_16.conduct = .no) :=
  outcomes check_8c0e0afa0314_16 e
example : tests check_8c0e0afa0314_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
