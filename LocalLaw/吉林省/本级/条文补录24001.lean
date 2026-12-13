import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第七十三条（节选）　本条例所称公路附属设施，是指公路、公路用地范围内为公路及通行车辆提供安全、通讯、检测、养护、机电、监控、收费、信息系统的设施；
地方文件明列术语与完整释义
-/
def check_7a7bb120f123_73 : Rule :=
  ⟨"公路附属设施", "公路、公路用地范围内为公路及通行车辆提供安全、通讯、检测、养护、机电、监控、收费、信息系统的设施"⟩
theorem rule_7a7bb120f123_73 (e : Review) :
    assess check_7a7bb120f123_73 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7a7bb120f123_73.term = .yes ∧
      ((e.description check_7a7bb120f123_73.meaning = .yes ∧ e.usage check_7a7bb120f123_73.term = .no) ∨
       (e.description check_7a7bb120f123_73.meaning = .no ∧ e.usage check_7a7bb120f123_73.term = .yes)) :=
  conflict_iff check_7a7bb120f123_73 e
example : tests check_7a7bb120f123_73 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第三条（节选）　本条例所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由，以及经常性谩骂、恐吓、侮辱、诽谤、宣扬隐私、威胁、骚扰、冷淡、漠视等方式，或者利用其他手段实施的身体、精神等侵害行为。
地方文件明列术语与完整释义
-/
def check_11c9488d5318_3 : Rule :=
  ⟨"家庭暴力", "家庭成员之间以殴打、捆绑、残害、限制人身自由，以及经常性谩骂、恐吓、侮辱、诽谤、宣扬隐私、威胁、骚扰、冷淡、漠视等方式，或者利用其他手段实施的身体、精神等侵害行为"⟩
theorem rule_11c9488d5318_3 (e : Review) :
    assess check_11c9488d5318_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_11c9488d5318_3.term = .yes ∧
      ((e.description check_11c9488d5318_3.meaning = .yes ∧ e.usage check_11c9488d5318_3.term = .no) ∨
       (e.description check_11c9488d5318_3.meaning = .no ∧ e.usage check_11c9488d5318_3.term = .yes)) :=
  conflict_iff check_11c9488d5318_3 e
example : tests check_11c9488d5318_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第三条（节选）　本条例所称规范性文件，是指本省各级人大及其常委会和县级以上人民政府、监察委员会、人民法院、人民检察院（以下称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，可以反复适用的文件。
地方文件明列术语与完整释义
-/
def check_cb0b626188a9_3 : Rule :=
  ⟨"规范性文件", "本省各级人大及其常委会和县级以上人民政府、监察委员会、人民法院、人民检察院（以下称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，可以反复适用的文件"⟩
theorem rule_cb0b626188a9_3 (e : Review) :
    assess check_cb0b626188a9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cb0b626188a9_3.term = .yes ∧
      ((e.description check_cb0b626188a9_3.meaning = .yes ∧ e.usage check_cb0b626188a9_3.term = .no) ∨
       (e.description check_cb0b626188a9_3.meaning = .no ∧ e.usage check_cb0b626188a9_3.term = .yes)) :=
  conflict_iff check_cb0b626188a9_3 e
example : tests check_cb0b626188a9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
