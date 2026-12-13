import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第二条（节选）　本条例所称元谋人遗址，是指经国务院公布为全国重点文物保护单位的元谋猿人遗址。
本法规术语与完整定义的双向比对
-/
def check_faceed255dce_2 : Rule :=
  ⟨"元谋人遗址", "经国务院公布为全国重点文物保护单位的元谋猿人遗址"⟩
theorem rule_faceed255dce_2 (e : Review) :
    assess check_faceed255dce_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_faceed255dce_2.term = .yes ∧
      ((e.description check_faceed255dce_2.meaning = .yes ∧ e.usage check_faceed255dce_2.term = .no) ∨
       (e.description check_faceed255dce_2.meaning = .no ∧ e.usage check_faceed255dce_2.term = .yes)) :=
  conflict_iff check_faceed255dce_2 e
example : tests check_faceed255dce_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第二条（节选）　本条例所称的元谋土林，是指分布在元谋县境内，由新生代半固结沉积物经水流冲刷形成的柱状、塔状、林状和丛状等形状的地貌，包括承载土林地貌的地基、土林地貌和土林之上承载的生态系统。
本法规术语与完整定义的双向比对
-/
def check_bbf0491bf909_2 : Rule :=
  ⟨"元谋土林", "分布在元谋县境内，由新生代半固结沉积物经水流冲刷形成的柱状、塔状、林状和丛状等形状的地貌，包括承载土林地貌的地基、土林地貌和土林之上承载的生态系统"⟩
theorem rule_bbf0491bf909_2 (e : Review) :
    assess check_bbf0491bf909_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bbf0491bf909_2.term = .yes ∧
      ((e.description check_bbf0491bf909_2.meaning = .yes ∧ e.usage check_bbf0491bf909_2.term = .no) ∨
       (e.description check_bbf0491bf909_2.meaning = .no ∧ e.usage check_bbf0491bf909_2.term = .yes)) :=
  conflict_iff check_bbf0491bf909_2 e
example : tests check_bbf0491bf909_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第三条（节选）　本条例所称的城乡特色风貌，是指以彝族文化为主、多民族文化并存，弘扬社会主义核心价值观，体现民族特色、地域特征，传承历史文化，并与生态环境要素、人文要素和空间控制要素相协调，具有个性的建筑、街区、村庄等外观风格与形象。
本法规术语与完整定义的双向比对
-/
def check_0425870c453e_3 : Rule :=
  ⟨"城乡特色风貌", "以彝族文化为主、多民族文化并存，弘扬社会主义核心价值观，体现民族特色、地域特征，传承历史文化，并与生态环境要素、人文要素和空间控制要素相协调，具有个性的建筑、街区、村庄等外观风格与形象"⟩
theorem rule_0425870c453e_3 (e : Review) :
    assess check_0425870c453e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0425870c453e_3.term = .yes ∧
      ((e.description check_0425870c453e_3.meaning = .yes ∧ e.usage check_0425870c453e_3.term = .no) ∨
       (e.description check_0425870c453e_3.meaning = .no ∧ e.usage check_0425870c453e_3.term = .yes)) :=
  conflict_iff check_0425870c453e_3 e
example : tests check_0425870c453e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第三十一条（节选）　本条例所称世居民族，是指自治州境内除实行区域自治的彝族外，还居住着的汉族、傈僳族、苗族、傣族、回族、白族、哈尼族、壮族等民族。
本法规术语与完整定义的双向比对
-/
def check_0425870c453e_31 : Rule :=
  ⟨"世居民族", "自治州境内除实行区域自治的彝族外，还居住着的汉族、傈僳族、苗族、傣族、回族、白族、哈尼族、壮族等民族"⟩
theorem rule_0425870c453e_31 (e : Review) :
    assess check_0425870c453e_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0425870c453e_31.term = .yes ∧
      ((e.description check_0425870c453e_31.meaning = .yes ∧ e.usage check_0425870c453e_31.term = .no) ∨
       (e.description check_0425870c453e_31.meaning = .no ∧ e.usage check_0425870c453e_31.term = .yes)) :=
  conflict_iff check_0425870c453e_31 e
example : tests check_0425870c453e_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规，符合新时代公民道德要求，维护公序良俗，引领良好社会风尚，推动社会进步的行为。
本法规术语与完整定义的双向比对
-/
def check_5982e5ac7c04_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规，符合新时代公民道德要求，维护公序良俗，引领良好社会风尚，推动社会进步的行为"⟩
theorem rule_5982e5ac7c04_3 (e : Review) :
    assess check_5982e5ac7c04_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5982e5ac7c04_3.term = .yes ∧
      ((e.description check_5982e5ac7c04_3.meaning = .yes ∧ e.usage check_5982e5ac7c04_3.term = .no) ∨
       (e.description check_5982e5ac7c04_3.meaning = .no ∧ e.usage check_5982e5ac7c04_3.term = .yes)) :=
  conflict_iff check_5982e5ac7c04_3 e
example : tests check_5982e5ac7c04_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
