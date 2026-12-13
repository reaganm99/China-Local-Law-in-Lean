import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第三十七条（节选）　本条例所称排水户，是指因从事制造、建筑、电力和燃气生产、科研、卫生、住宿餐饮、娱乐经营、居民服务和其他服务等活动向城市排水管网及其附属设施排放污水的单位和个体经营者。
本法规术语与完整定义的双向比对
-/
def check_0ecadfda04d0_37 : Rule :=
  ⟨"排水户", "因从事制造、建筑、电力和燃气生产、科研、卫生、住宿餐饮、娱乐经营、居民服务和其他服务等活动向城市排水管网及其附属设施排放污水的单位和个体经营者"⟩
theorem rule_0ecadfda04d0_37 (e : Review) :
    assess check_0ecadfda04d0_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ecadfda04d0_37.term = .yes ∧
      ((e.description check_0ecadfda04d0_37.meaning = .yes ∧ e.usage check_0ecadfda04d0_37.term = .no) ∨
       (e.description check_0ecadfda04d0_37.meaning = .no ∧ e.usage check_0ecadfda04d0_37.term = .yes)) :=
  conflict_iff check_0ecadfda04d0_37 e
example : tests check_0ecadfda04d0_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第十二条（节选）　本条例所称封建迷信祭祀用品，是指用于祭祀活动的冥纸、冥币、纸钱、纸人、纸牛、纸马，以及仿制的金银锭、各类住房、交通工具、生活用品、证件等物品。
本法规术语与完整定义的双向比对
-/
def check_2c90b9e5672d_12 : Rule :=
  ⟨"封建迷信祭祀用品", "用于祭祀活动的冥纸、冥币、纸钱、纸人、纸牛、纸马，以及仿制的金银锭、各类住房、交通工具、生活用品、证件等物品"⟩
theorem rule_2c90b9e5672d_12 (e : Review) :
    assess check_2c90b9e5672d_12 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2c90b9e5672d_12.term = .yes ∧
      ((e.description check_2c90b9e5672d_12.meaning = .yes ∧ e.usage check_2c90b9e5672d_12.term = .no) ∨
       (e.description check_2c90b9e5672d_12.meaning = .no ∧ e.usage check_2c90b9e5672d_12.term = .yes)) :=
  conflict_iff check_2c90b9e5672d_12 e
example : tests check_2c90b9e5672d_12 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第二条（节选）　本条例所称水土流失是指各种自然因素和人为因素造成的水土资源、地表植被的破坏和损失。
本法规术语与完整定义的双向比对
-/
def check_68580fe61262_2 : Rule :=
  ⟨"水土流失", "各种自然因素和人为因素造成的水土资源、地表植被的破坏和损失"⟩
theorem rule_68580fe61262_2 (e : Review) :
    assess check_68580fe61262_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_68580fe61262_2.term = .yes ∧
      ((e.description check_68580fe61262_2.meaning = .yes ∧ e.usage check_68580fe61262_2.term = .no) ∨
       (e.description check_68580fe61262_2.meaning = .no ∧ e.usage check_68580fe61262_2.term = .yes)) :=
  conflict_iff check_68580fe61262_2 e
example : tests check_68580fe61262_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第三十四条（节选）　本条例所称“技术障碍”，是指通过更改软件程序、变动硬件设施、擅自设定电梯控制权限，实施远程控制等技术手段影响电梯正常运行的行为。
本法规术语与完整定义的双向比对
-/
def check_757531087719_34 : Rule :=
  ⟨"“技术障碍”", "通过更改软件程序、变动硬件设施、擅自设定电梯控制权限，实施远程控制等技术手段影响电梯正常运行的行为"⟩
theorem rule_757531087719_34 (e : Review) :
    assess check_757531087719_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_757531087719_34.term = .yes ∧
      ((e.description check_757531087719_34.meaning = .yes ∧ e.usage check_757531087719_34.term = .no) ∨
       (e.description check_757531087719_34.meaning = .no ∧ e.usage check_757531087719_34.term = .yes)) :=
  conflict_iff check_757531087719_34 e
example : tests check_757531087719_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第二条（节选）　本条例所称科协是指县及县以上科学技术协会。
本法规术语与完整定义的双向比对
-/
def check_5f03ad9ae78d_2 : Rule :=
  ⟨"科协", "县及县以上科学技术协会"⟩
theorem rule_5f03ad9ae78d_2 (e : Review) :
    assess check_5f03ad9ae78d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5f03ad9ae78d_2.term = .yes ∧
      ((e.description check_5f03ad9ae78d_2.meaning = .yes ∧ e.usage check_5f03ad9ae78d_2.term = .no) ∨
       (e.description check_5f03ad9ae78d_2.meaning = .no ∧ e.usage check_5f03ad9ae78d_2.term = .yes)) :=
  conflict_iff check_5f03ad9ae78d_2 e
example : tests check_5f03ad9ae78d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第二条（节选）　本条例所称绿化，是指植树造林、种花、种草以及提高绿化质量等绿化建设。
本法规术语与完整定义的双向比对
-/
def check_97a3e3e7b107_2 : Rule :=
  ⟨"绿化", "植树造林、种花、种草以及提高绿化质量等绿化建设"⟩
theorem rule_97a3e3e7b107_2 (e : Review) :
    assess check_97a3e3e7b107_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_97a3e3e7b107_2.term = .yes ∧
      ((e.description check_97a3e3e7b107_2.meaning = .yes ∧ e.usage check_97a3e3e7b107_2.term = .no) ∨
       (e.description check_97a3e3e7b107_2.meaning = .no ∧ e.usage check_97a3e3e7b107_2.term = .yes)) :=
  conflict_iff check_97a3e3e7b107_2 e
example : tests check_97a3e3e7b107_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第二条（节选）　本条例所称高危体育经营活动，是指国家规定的高危体育经营活动。
本法规术语与完整定义的双向比对
-/
def check_d67817f844a9_2 : Rule :=
  ⟨"高危体育经营活动", "国家规定的高危体育经营活动"⟩
theorem rule_d67817f844a9_2 (e : Review) :
    assess check_d67817f844a9_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d67817f844a9_2.term = .yes ∧
      ((e.description check_d67817f844a9_2.meaning = .yes ∧ e.usage check_d67817f844a9_2.term = .no) ∨
       (e.description check_d67817f844a9_2.meaning = .no ∧ e.usage check_d67817f844a9_2.term = .yes)) :=
  conflict_iff check_d67817f844a9_2 e
example : tests check_d67817f844a9_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
