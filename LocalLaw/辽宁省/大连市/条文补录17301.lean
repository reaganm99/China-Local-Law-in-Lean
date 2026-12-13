import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第二条（节选）　本条例所称引水供水工程设施，是指以水库、河流为水源所建成的向本市辖区供水为主的各种引水供水工程设施，包括自水库、河流取水口至各净水厂沿线的暗渠、隧洞、取水头部、倒虹吸、输水河道、拦河闸、加压泵站、原水输送管道、海底输水管道、原水厂、净水厂、配水池、受水池及各种阀室（井）、计量装置、过水路面、出水口、拦沙堰、里程桩、通讯设备、防洪工程等附属设施。
地方用语在完整释义下的个案归类
-/
def check_f432d589e71f_2 : Rule :=
  ⟨"引水供水工程设施", "以水库、河流为水源所建成的向本市辖区供水为主的各种引水供水工程设施，包括自水库、河流取水口至各净水厂沿线的暗渠、隧洞、取水头部、倒虹吸、输水河道、拦河闸、加压泵站、原水输送管道、海底输水管道、原水厂、净水厂、配水池、受水池及各种阀室（井）、计量装置、过水路面、出水口、拦沙堰、里程桩、通讯设备、防洪工程等附属设施"⟩
theorem rule_f432d589e71f_2 (e : Review) :
    assess check_f432d589e71f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f432d589e71f_2.term = .yes ∧
      ((e.description check_f432d589e71f_2.meaning = .yes ∧ e.usage check_f432d589e71f_2.term = .no) ∨
       (e.description check_f432d589e71f_2.meaning = .no ∧ e.usage check_f432d589e71f_2.term = .yes)) :=
  conflict_iff check_f432d589e71f_2 e
example : tests check_f432d589e71f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
